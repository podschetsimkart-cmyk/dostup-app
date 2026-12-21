; Установщик «Доступ» (Inno Setup 6). Собирается в CI:
;   iscc /DAppVersion=1.0.0 /DPayload=<папка с Dostup.exe> /DAssets=<картинки> /DOutDir=<куда> installer.iss
; Сам ставит программу её же встроенный установщик (Dostup.exe --silent-install):
; он создаёт службу, ярлыки «Доступ» и запись «Удалить» в Windows. Inno — только оболочка на русском
; с финальной страницей канала @stich_lab.

#ifndef AppVersion
  #define AppVersion "1.0.0"
#endif

[Setup]
AppId={{6B0F3E5C-5D7B-4B57-9E43-D0C7A1F2B001}
AppName=Доступ
AppVersion={#AppVersion}
AppVerName=Доступ {#AppVersion}
AppPublisher=stich_lab
AppPublisherURL=https://t.me/stich_lab
AppSupportURL=https://github.com/podschetsimkart-cmyk/dostup-app
VersionInfoDescription=Установка программы Доступ
VersionInfoProductName=Доступ
VersionInfoVersion={#AppVersion}
CreateAppDir=no
Uninstallable=no
PrivilegesRequired=admin
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
DisableWelcomePage=no
DisableReadyPage=yes
DisableProgramGroupPage=yes
WizardStyle=modern
WizardSizePercent=110
WizardImageFile={#Assets}\wizard_side.bmp,{#Assets}\wizard_side_2x.bmp
WizardSmallImageFile={#Assets}\wizard_small.bmp,{#Assets}\wizard_small_2x.bmp
SetupIconFile=..\icon.ico
OutputDir={#OutDir}
OutputBaseFilename=Dostup-{#AppVersion}-setup
Compression=lzma2/ultra64
SolidCompression=yes
ShowLanguageDialog=no

[Languages]
Name: "ru"; MessagesFile: "compiler:Languages\Russian.isl"

[Messages]
ru.WelcomeLabel1=Установка «Доступ»
ru.WelcomeLabel2=«Доступ» — удалённый доступ к компьютеру через собственный сервер.%n%nПрограмма будет установлена как служба, чтобы к этому компьютеру можно было подключиться в любое время.
ru.FinishedHeadingLabel=Готово
ru.FinishedLabelNoIcons=«Доступ» установлен.
ru.FinishedLabel=«Доступ» установлен.

[Files]
Source: "{#Payload}\*"; DestDir: "{tmp}\payload"; Flags: recursesubdirs createallsubdirs ignoreversion
Source: "{#Assets}\qr_stich_lab.bmp"; Flags: dontcopy

[Run]
Filename: "{commonpf64}\Dostup\Dostup.exe"; Description: "Запустить «Доступ»"; Flags: postinstall nowait skipifsilent runasoriginaluser
Filename: "https://t.me/stich_lab"; Description: "Открыть канал @stich_lab"; Flags: postinstall shellexec nowait skipifsilent runasoriginaluser

[Code]
var
  QrPanel: TPanel;
  QrImage: TBitmapImage;
  ChannelLabel: TNewStaticText;
  InstallError: String;

procedure InitializeWizard;
var
  QrFile: String;
  QrSize: Integer;
begin
  ExtractTemporaryFile('qr_stich_lab.bmp');
  QrFile := ExpandConstant('{tmp}\qr_stich_lab.bmp');
  QrSize := ScaleX(120);

  // Картинка — неоконный элемент, её перекрывает список галочек; кладём её в панель (окно).
  QrPanel := TPanel.Create(WizardForm.FinishedPage);
  QrPanel.Parent := WizardForm.FinishedPage;
  QrPanel.BevelOuter := bvNone;
  QrPanel.Color := clWindow;
  QrPanel.Width := QrSize;
  QrPanel.Height := QrSize;
  QrPanel.Left := WizardForm.FinishedLabel.Left;
  QrPanel.Top := WizardForm.FinishedPage.Height - QrSize - ScaleY(8);

  QrImage := TBitmapImage.Create(QrPanel);
  QrImage.Parent := QrPanel;
  QrImage.Bitmap.LoadFromFile(QrFile);
  QrImage.Stretch := True;
  QrImage.Left := 0;
  QrImage.Top := 0;
  QrImage.Width := QrSize;
  QrImage.Height := QrSize;

  ChannelLabel := TNewStaticText.Create(WizardForm.FinishedPage);
  ChannelLabel.Parent := WizardForm.FinishedPage;
  ChannelLabel.AutoSize := False;
  ChannelLabel.WordWrap := True;
  ChannelLabel.Left := QrPanel.Left + QrSize + ScaleX(12);
  ChannelLabel.Width := WizardForm.FinishedLabel.Left + WizardForm.FinishedLabel.Width - ChannelLabel.Left;
  ChannelLabel.Top := QrPanel.Top + ScaleY(10);
  ChannelLabel.Height := QrSize;
  ChannelLabel.Caption :=
    'Подпишитесь на Telegram-канал @stich_lab — там новости и обновления «Доступа».' + #13#10 + #13#10 +
    'Наведите камеру телефона на QR-код или откройте ссылку t.me/stich_lab.';
end;

procedure CurPageChanged(CurPageID: Integer);
begin
  if CurPageID = wpFinished then
  begin
    WizardForm.RunList.Height := QrPanel.Top - WizardForm.RunList.Top - ScaleY(8);
    QrPanel.BringToFront;
    ChannelLabel.BringToFront;
  end;
end;

procedure CurStepChanged(CurStep: TSetupStep);
var
  ResultCode: Integer;
begin
  if CurStep = ssPostInstall then
  begin
    WizardForm.StatusLabel.Caption := 'Настраиваем службу «Доступ»…';
    if not Exec(ExpandConstant('{tmp}\payload\Dostup.exe'), '--silent-install printer=0', ExpandConstant('{tmp}\payload'),
                SW_HIDE, ewWaitUntilTerminated, ResultCode) then
      InstallError := SysErrorMessage(ResultCode)
    else if not FileExists(ExpandConstant('{commonpf64}\Dostup\Dostup.exe')) then
      InstallError := 'программа не скопировалась в Program Files';
    if InstallError <> '' then
      MsgBox('Не удалось завершить установку: ' + InstallError + '.' + #13#10 +
             'Запустите установщик ещё раз от имени администратора.', mbError, MB_OK);
  end;
end;
