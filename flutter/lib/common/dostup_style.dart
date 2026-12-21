// «Доступ» — единый язык оформления.
//
// THESIS: утилита уровня «Системных настроек» macOS — ID и пароль главные на экране;
//   отказ от тесной серой колонки с синими полосками и розовых промо-плашек RustDesk.
// OWN-WORLD: светлое #F5F5F7 / тёмное #1E1E1E окно, белые (#2C2C2E) сгруппированные
//   карточки с радиусом 12, волосяные разделители вместо рамок, один акцент — системный
//   синий #007AFF/#0A84FF, переключатели как в macOS, системный шрифт.
// STORY: открыл — видишь «Ваш ID» крупно группами «123 456 789» и пароль; продиктовал;
//   или вписал чужой ID и нажал «Подключиться».
// FIRST VIEWPORT: слева боковая панель 300px с карточкой «Ваш ID» и паролем; справа
//   заголовок «Подключиться к компьютеру», поле ID 44px и синяя кнопка, ниже плитки
//   недавних компьютеров.
// FORM: roll waived: form pinned by owner's request (macOS Sonoma/Sequoia system apps).
// FINISH: unreviewed and undocumented is unfinished; this build ends with the finish
//   review, the verdict, DESIGN.md, and every shipping raster carrying its provenance

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

const String kStichLabUrl = 'https://t.me/stich_lab';
const String kDostupSourceUrl = 'https://github.com/podschetsimkart-cmyk/dostup-app';
const String kDostupVersion = '1.0.0';

class DS {
  DS._();

  static const Color accentLight = Color(0xFF007AFF);
  static const Color accentDark = Color(0xFF0A84FF);
  static const Color green = Color(0xFF34C759);
  static const Color orange = Color(0xFFFF9500);
  static const Color red = Color(0xFFFF3B30);

  static const double rCard = 12;
  static const double rControl = 8;
  static const double rTile = 10;

  /// Системный шрифт: Segoe UI Variable на Windows 11, Segoe UI на Windows 10,
  /// Roboto на Android (там семейство не задаём).
  static const String? fontFamily = null;
  static const List<String> fontFallback = [
    'Segoe UI Variable Text',
    'Segoe UI',
    'Roboto',
    'Helvetica Neue',
    'Arial',
  ];

  static bool dark(BuildContext c) => Theme.of(c).brightness == Brightness.dark;

  static Color accent(BuildContext c) => dark(c) ? accentDark : accentLight;
  static Color window(BuildContext c) =>
      dark(c) ? const Color(0xFF1E1E1E) : const Color(0xFFF5F5F7);
  static Color surface(BuildContext c) =>
      dark(c) ? const Color(0xFF2C2C2E) : Colors.white;
  static Color sidebar(BuildContext c) =>
      dark(c) ? const Color(0xFF262628) : const Color(0xFFECECEF);
  static Color separator(BuildContext c) =>
      dark(c) ? const Color(0x24FFFFFF) : const Color(0x1A000000);
  static Color label(BuildContext c) =>
      dark(c) ? const Color(0xFFF5F5F7) : const Color(0xFF1D1D1F);
  static Color secondary(BuildContext c) =>
      dark(c) ? const Color(0xFF98989D) : const Color(0xFF6E6E73);
  static Color tertiary(BuildContext c) =>
      dark(c) ? const Color(0xFF636366) : const Color(0xFFAEAEB2);
  static Color fill(BuildContext c) =>
      dark(c) ? const Color(0x2E767680) : const Color(0x14767680);
  static Color hover(BuildContext c) =>
      dark(c) ? const Color(0x14FFFFFF) : const Color(0x0D000000);

  static TextStyle largeTitle(BuildContext c) => TextStyle(
      fontSize: 26, fontWeight: FontWeight.w700, height: 1.2, color: label(c));
  static TextStyle title(BuildContext c) => TextStyle(
      fontSize: 20, fontWeight: FontWeight.w600, height: 1.25, color: label(c));
  static TextStyle headline(BuildContext c) => TextStyle(
      fontSize: 15, fontWeight: FontWeight.w600, height: 1.3, color: label(c));
  static TextStyle body(BuildContext c) => TextStyle(
      fontSize: 14, fontWeight: FontWeight.w400, height: 1.35, color: label(c));
  static TextStyle footnote(BuildContext c) => TextStyle(
      fontSize: 12, fontWeight: FontWeight.w400, height: 1.35, color: secondary(c));
  static TextStyle sectionTitle(BuildContext c) => TextStyle(
      fontSize: 13, fontWeight: FontWeight.w600, height: 1.3, color: secondary(c));

  static BoxDecoration card(BuildContext c, {double radius = rCard}) =>
      BoxDecoration(
        color: surface(c),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: separator(c), width: 0.5),
        boxShadow: dark(c)
            ? null
            : const [
                BoxShadow(
                    color: Color(0x0A000000),
                    blurRadius: 6,
                    offset: Offset(0, 1)),
              ],
      );
}

/// Сгруппированный список как в «Системных настройках»: заголовок над карточкой,
/// строки разделены волосяной линией.
class DSGroup extends StatelessWidget {
  final String? title;
  final String? footer;
  final List<Widget> children;
  final EdgeInsetsGeometry margin;
  final EdgeInsetsGeometry rowPadding;

  const DSGroup({
    Key? key,
    this.title,
    this.footer,
    required this.children,
    this.margin = const EdgeInsets.only(bottom: 24),
    this.rowPadding = const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      if (i > 0) {
        rows.add(Divider(
            height: 0.5,
            thickness: 0.5,
            indent: 16,
            endIndent: 0,
            color: DS.separator(context)));
      }
      rows.add(Padding(padding: rowPadding, child: children[i]));
    }
    return Padding(
      padding: margin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null && title!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(left: 4, bottom: 8),
              child: Text(title!, style: DS.sectionTitle(context)),
            ),
          Container(
            decoration: DS.card(context),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: rows,
            ),
          ),
          if (footer != null && footer!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(left: 4, top: 8),
              child: Text(footer!, style: DS.footnote(context)),
            ),
        ],
      ),
    );
  }
}

/// Маленькая круглая кнопка-иконка с подсветкой при наведении.
class DSIconButton extends StatefulWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final double size;

  const DSIconButton({
    Key? key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.size = 30,
  }) : super(key: key);

  @override
  State<DSIconButton> createState() => _DSIconButtonState();
}

class _DSIconButtonState extends State<DSIconButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        cursor: widget.onPressed == null
            ? SystemMouseCursors.basic
            : SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onPressed,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              color: _hover ? DS.hover(context) : Colors.transparent,
              borderRadius: BorderRadius.circular(DS.rControl),
            ),
            child: Icon(widget.icon,
                size: widget.size * 0.56,
                color: _hover ? DS.label(context) : DS.secondary(context)),
          ),
        ),
      ),
    );
  }
}

/// Переключатель как в macOS / iOS.
class DSSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;

  const DSSwitch({Key? key, required this.value, required this.onChanged})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isMobile = Theme.of(context).platform == TargetPlatform.android ||
        Theme.of(context).platform == TargetPlatform.iOS;
    final scale = isMobile ? 0.9 : 0.72;
    return SizedBox(
      width: 51 * scale,
      height: 31 * scale,
      child: FittedBox(
        fit: BoxFit.contain,
        child: CupertinoSwitch(
          value: value,
          activeColor: DS.accent(context),
          onChanged: onChanged,
        ),
      ),
    );
  }
}

void dsCopy(String text) {
  Clipboard.setData(ClipboardData(text: text));
}

/// Блок канала @stich_lab: QR-код (рисуется из ссылки при запуске) и кнопка.
class StichLabCard extends StatelessWidget {
  final bool compact;
  const StichLabCard({Key? key, this.compact = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final qr = Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(DS.rTile),
        border: Border.all(color: DS.separator(context), width: 0.5),
      ),
      child: QrImageView(
        data: kStichLabUrl,
        version: QrVersions.auto,
        size: compact ? 96 : 112,
        padding: EdgeInsets.zero,
        backgroundColor: Colors.white,
        eyeStyle: const QrEyeStyle(
            eyeShape: QrEyeShape.square, color: Color(0xFF1D1D1F)),
        dataModuleStyle: const QrDataModuleStyle(
            dataModuleShape: QrDataModuleShape.square,
            color: Color(0xFF1D1D1F)),
      ),
    );
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Канал @stich_lab в Telegram', style: DS.headline(context)),
        const SizedBox(height: 6),
        Text(
          'Новости и обновления «Доступа». Подпишитесь — наведите камеру телефона на QR-код или нажмите кнопку.',
          style: DS.footnote(context),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 32,
          child: ElevatedButton.icon(
            onPressed: () => launchUrlString(kStichLabUrl,
                mode: LaunchMode.externalApplication),
            icon: const Icon(Icons.send_rounded, size: 16),
            label: const Text('Открыть канал'),
          ),
        ),
      ],
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        qr,
        const SizedBox(width: 16),
        Expanded(child: text),
      ],
    );
  }
}

/// Строка об основе и исходниках (обязательна по AGPL).
class DostupLicenseLine extends StatelessWidget {
  const DostupLicenseLine({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Text('Основано на RustDesk (AGPL-3.0). Исходный код: ',
            style: DS.footnote(context)),
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () => launchUrlString(kDostupSourceUrl,
                mode: LaunchMode.externalApplication),
            child: Text(
              kDostupSourceUrl,
              style: DS.footnote(context).copyWith(color: DS.accent(context)),
            ),
          ),
        ),
      ],
    );
  }
}

/// Шапка «О программе»: иконка, имя, версия.
class DostupAppHeader extends StatelessWidget {
  final String coreVersion;
  const DostupAppHeader({Key? key, required this.coreVersion}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Image.asset('assets/icon.png', width: 64, height: 64,
              errorBuilder: (_, __, ___) {
            return Container(width: 64, height: 64, color: DS.accent(context));
          }),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Доступ', style: DS.largeTitle(context)),
              const SizedBox(height: 2),
              Text('Версия $kDostupVersion · ядро $coreVersion',
                  style: DS.footnote(context)),
            ],
          ),
        ),
      ],
    );
  }
}
