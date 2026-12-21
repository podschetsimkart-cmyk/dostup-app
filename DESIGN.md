---
name: Доступ
description: Удалённый доступ через свой сервер — тихая утилита в духе «Системных настроек» macOS
colors:
  accent-blue: "#007AFF"
  accent-blue-dark: "#0A84FF"
  window-light: "#F5F5F7"
  window-dark: "#1E1E1E"
  surface-light: "#FFFFFF"
  surface-dark: "#2C2C2E"
  sidebar-light: "#ECECEF"
  sidebar-dark: "#262628"
  label-light: "#1D1D1F"
  label-dark: "#F5F5F7"
  secondary-light: "#6E6E73"
  secondary-dark: "#98989D"
  tertiary-light: "#AEAEB2"
  tertiary-dark: "#636366"
  separator-light: "#0000001A"
  separator-dark: "#FFFFFF24"
  hover-light: "#0000000D"
  hover-dark: "#FFFFFF14"
  fill-light: "#76768014"
  fill-dark: "#7676802E"
  field-dark: "#1C1C1E"
  status-green: "#34C759"
  status-red: "#FF3B30"
  status-red-dark: "#FF453A"
  tile-blue-top: "#5AA2FF"
  tile-blue-bottom: "#2F7CF6"
  mobile-grouped-light: "#F2F2F7"
  mobile-grouped-dark: "#000000"
typography:
  id-display:
    fontFamily: "Segoe UI Variable Text, Segoe UI, Roboto, Helvetica Neue, Arial"
    fontSize: "30px"
    fontWeight: 600
    letterSpacing: "0.5px"
    fontFeature: "tnum"
  large-title:
    fontFamily: "Segoe UI Variable Text, Segoe UI, Roboto, Helvetica Neue, Arial"
    fontSize: "26px"
    fontWeight: 700
    lineHeight: 1.2
  title:
    fontFamily: "Segoe UI Variable Text, Segoe UI, Roboto, Helvetica Neue, Arial"
    fontSize: "20px"
    fontWeight: 600
    lineHeight: 1.25
  dialog-title:
    fontFamily: "Segoe UI Variable Text, Segoe UI, Roboto, Helvetica Neue, Arial"
    fontSize: "17px"
    fontWeight: 600
  headline:
    fontFamily: "Segoe UI Variable Text, Segoe UI, Roboto, Helvetica Neue, Arial"
    fontSize: "15px"
    fontWeight: 600
    lineHeight: 1.3
  body:
    fontFamily: "Segoe UI Variable Text, Segoe UI, Roboto, Helvetica Neue, Arial"
    fontSize: "14px"
    fontWeight: 400
    lineHeight: 1.35
  section-title:
    fontFamily: "Segoe UI Variable Text, Segoe UI, Roboto, Helvetica Neue, Arial"
    fontSize: "13px"
    fontWeight: 600
    lineHeight: 1.3
  footnote:
    fontFamily: "Segoe UI Variable Text, Segoe UI, Roboto, Helvetica Neue, Arial"
    fontSize: "12px"
    fontWeight: 400
    lineHeight: 1.35
rounded:
  segment: "7px"
  control: "8px"
  tile: "10px"
  card: "12px"
  dialog: "14px"
spacing:
  xs: "4px"
  sm: "8px"
  md: "12px"
  lg: "16px"
  xl: "20px"
  xxl: "24px"
components:
  button-primary:
    backgroundColor: "{colors.accent-blue}"
    textColor: "{colors.surface-light}"
    typography: "{typography.body}"
    rounded: "{rounded.control}"
    padding: "0 16px"
    height: "32px"
  button-primary-hero:
    backgroundColor: "{colors.accent-blue}"
    textColor: "{colors.surface-light}"
    rounded: "{rounded.control}"
    padding: "0 28px"
    height: "40px"
  button-secondary:
    backgroundColor: "{colors.surface-light}"
    textColor: "{colors.label-light}"
    rounded: "{rounded.control}"
    padding: "0 16px"
  icon-button:
    textColor: "{colors.secondary-light}"
    rounded: "{rounded.control}"
    size: "30px"
  icon-button-hover:
    backgroundColor: "{colors.hover-light}"
    textColor: "{colors.label-light}"
  input-id:
    backgroundColor: "{colors.surface-light}"
    textColor: "{colors.label-light}"
    rounded: "{rounded.control}"
    padding: "12px"
    height: "44px"
  card-group:
    backgroundColor: "{colors.surface-light}"
    rounded: "{rounded.card}"
    padding: "10px 16px"
  segment-selected:
    backgroundColor: "{colors.surface-light}"
    textColor: "{colors.label-light}"
    rounded: "{rounded.segment}"
    padding: "0 10px"
  settings-nav-selected:
    backgroundColor: "{colors.accent-blue}"
    textColor: "{colors.surface-light}"
    rounded: "{rounded.segment}"
---

# Design System: Доступ

## Overview

**Creative North Star: "Системные настройки"**

«Доступ» выглядит как встроенная утилита macOS Sonoma/Sequoia, перенесённая на Windows и Android: светло-серое окно, белые сгруппированные карточки, волосяные разделители, один системный синий. Главное на экране — «Ваш ID» крупными цифрами группами по три и пароль рядом: их диктуют по телефону людям, которые не технари. Всё остальное отступает: подписи серые, иконки серые до наведения, акцент только у действия.

Плотность умеренная, как в настольной системной панели: боковая колонка 300px, справа крупный заголовок, поле ID и синяя кнопка. Глубина — тоном и тонкой линией, а не тенями. Две темы зеркальны по ролям, тёмная повторяет тёмную палитру Apple.

**Key Characteristics:**
- Один акцент — системный синий; зелёный и красный только как статус.
- Сгруппированные карточки радиусом 12 с волосяной рамкой 0.5px.
- Системный шрифт, без своего дисплейного шрифта; цифры ID и пароля моноширинные по ширине (tabular).
- Иконки контурные и скруглённые (`*_outlined`, `*_rounded`), серые в покое.
- Русские тексты интерфейса, обычный регистр, без капса.

## Colors

Нейтральная серо-белая палитра Apple с одним синим голосом.

### Primary
- **Системный синий** (accent-blue / accent-blue-dark): заливка главной кнопки, выбранный пункт в навигации настроек, иконка выбранной вкладки, переключатели во включённом состоянии, ссылки, иконки строк в мобильных настройках. В тёмной теме — более светлый вариант.

### Neutral
- **Окно** (window-light / window-dark): фон правой части и всего окна.
- **Боковая панель** (sidebar-light / sidebar-dark): левая колонка; сверху вниз чуть темнеет на величину hover-тона.
- **Поверхность** (surface-light / surface-dark): карточки, диалоги, меню, выбранный сегмент.
- **Текст** (label-*): основной текст и цифры ID. **Вторичный** (secondary-*): подписи групп, пояснения, иконки в покое. **Третичный** (tertiary-*): подсказки в полях.
- **Разделитель** (separator-*): рамки карточек и линии между строками. **Наведение** (hover-*): подложка кнопок-иконок, пунктов, сегментов. **Заливка** (fill-*): фон неактивной кнопки.
- **Мобильные настройки** (mobile-grouped-*): фон iOS-списка на Android, секции на нём — белые / field-dark.

### Tertiary
- **Плитка компьютера** (tile-blue-top → tile-blue-bottom): вертикальный градиент на плитке недавнего компьютера и на аватаре входящего подключения, одинаковый для всех — вместо случайных цветов.

### Named Rules
**The One Voice Rule.** Синий — единственный цвет действия. Статусные зелёный и красный не становятся фоном кнопок общего назначения: зелёный — «Принять и повысить права», красный — «Отключить» в окне входящего подключения, и только; «Принять» — синяя, «Отклонить» — нейтральная обводка.

**The Tinted Notice Rule.** Подсказка или предупреждение — это карточка с синим тоном 8% поверх поверхности и рамкой синего 25%, а не цветная плашка.

## Typography

**Body Font:** системный — Segoe UI Variable Text на Windows 11 (Segoe UI на Windows 10), Roboto на Android.

**Character:** без собственного голоса шрифта: иерархию делают размер и вес, как в системных приложениях.

### Hierarchy
- **ID-дисплей** (600, 30px, разрядка 0.5, tabular): только «Ваш ID»; пароль — 500, 20px, tabular, разрядка 1–2; ввод чужого ID — 500, 20px.
- **Large Title** (700, 26px, 1.2): заголовок экрана («Подключиться к компьютеру»), имя в «О программе».
- **Title** (600, 20px, 1.25): имя программы в шапке боковой панели.
- **Dialog Title** (600, 17px): заголовки диалогов и мобильной шапки.
- **Headline** (600, 15px, 1.3): заголовок внутри карточки.
- **Body** (400, 14px, 1.35): строки и кнопки; 13px — текст подсказки-карточки, сегменты, «Настройки».
- **Section Title** (600, 13px, вторичный цвет): подпись над группой («Ваш ID», «Пароль», заголовки карточек настроек).
- **Footnote** (400, 12px, вторичный): пояснения под группой, строка лицензии.

### Named Rules
**The Dictation Rule.** Всё, что диктуют голосом (ID, пароль), набирается моноширинными по ширине цифрами и группами; ID — самый крупный текст в окне.

## Layout

Настольное окно: слева боковая панель 300px (шапка с иконкой 28px и именем, карточка «Ваш ID», карточки-подсказки, внизу кнопка «Настройки»), справа экран подключения с полями 20px слева. Внутри — шаг 4/8/12/16/20/24: карточки отстоят от края панели на 16, внутренний отступ карточки 14–16, между группами 24, подпись над группой — 8 над карточкой и 4 от края. Настройки: колонка разделов слева с пунктами высотой в одну строку, справа карточки фиксированной ширины с отступом 24 слева и 20 сверху. Android: iOS-стиль сгруппированного списка на сером фоне, нижняя навигация без тени, подписи 11px.

## Elevation & Depth

Плоско. Глубина — тоном (окно → поверхность) и волосяной рамкой 0.5px. В светлой теме карточка несёт едва заметную тень, в тёмной теме теней нет. Меню (тень 8) и диалоги (тень 24) — системная Material-тень поверх скруглённой рамки.

### Shadow Vocabulary
- **Карточка** (`0 1px 6px rgba(0,0,0,0.04)`, только светлая тема): все сгруппированные карточки.

### Named Rules
**The Hairline Rule.** Границы — 0.5px цвета separator; строки внутри группы делятся линией с отступом 16 слева, а не отдельными рамками.

## Shapes

Мягкие скругления по шкале: 7 — сегмент и пункт навигации, 8 — кнопки, поля, кнопки-иконки, 10 — плитки, меню, QR, снекбар, 12 — карточки и аватар, 14 — диалоги и иконка приложения 64px (28px — радиус 7). Без острых углов и без пилюль.

## Components

### Buttons
- **Главная:** синяя заливка, белый текст 14/500, радиус 8, без тени и без всплеска; на экране подключения — высота 40, поля 28, текст 15/600; в карточках — высота 32 во всю ширину.
- **Вторичная:** поверхность, рамка (`#00000026` / `#FFFFFF3D`), текст основного цвета.
- **Текстовая:** синий текст, радиус 8.
- **Кнопка-иконка:** 30px (26 для второстепенной), иконка 56% размера, серая; при наведении — подложка hover и иконка основного цвета, 150ms. Всегда с подсказкой.

### Cards / Containers
- **Сгруппированная карточка:** поверхность, радиус 12, рамка 0.5px, тень только в светлой теме; подпись группы сверху, footnote снизу, строки 16×10.
- **Карточка-подсказка:** синий тон 8%, рамка синего 25%, заголовок Headline, кнопка во всю ширину.

### Inputs / Fields
- **Поле ID:** высота 44, радиус 8, рамка 1px separator, белая заливка (в тёмной — field-dark), иконка компьютера 20px слева, подсказка третичным цветом 17px.
- **Переключатель:** на ПК — DSSwitch (CupertinoSwitch синего цвета, масштаб 0.72) справа от подписи; на Android — переключатели iOS-списка settings_ui (platform: iOS) по просьбе владельца об «эппловском» виде.
- **Выбор темы:** сегментированный переключатель «Светлая / Тёмная / Как в системе» справа от подписи «Оформление».
- **Служба:** строка «Служба удалённого доступа» со статусом (зелёный «Работает» / красный «Остановлена») и обведённой кнопкой справа.

### Navigation
- **Сегменты списка компьютеров:** без фона; выбранный — поверхность с рамкой 0.5px, иконка синяя, текст 13/600; невыбранный — серый 13/400, подложка hover при наведении.
- **Разделы настроек:** выбранный пункт залит синим, белые иконка и текст 14/600; остальные — синие иконки, текст основного цвета.
- **Вкладки окна:** выбранная вкладка — поверхность, иконка синяя; разделители и наведение — separator/hover.

### Блок канала @stich_lab
QR 112px (96 в компактном виде) на белом с радиусом 10 и рамкой 0.5px, справа Headline, footnote и главная кнопка высотой 32. Обязателен в «О программе»; цвет модулей QR — label-light на белом в обеих темах.

### Окно входящего подключения
Карточка с аватаром-плиткой 56px (градиент плитки, белая буква 28/600, радиус 12), имя 18/600, ID и тип 12–13 вторичным; кнопки «Принять» синяя, «Отклонить» нейтральная с обводкой, «Отключить» красная, «Принять и повысить права» зелёная.

## Do's and Don'ts

### Do:
- **Do** держать один синий акцент; второй цвет — только статус.
- **Do** собирать новые экраны из сгруппированных карточек: подпись Section Title сверху, карточка радиусом 12, строки через волосяную линию.
- **Do** набирать ID и пароли моноширинными по ширине цифрами и крупнее всего остального.
- **Do** оставлять иконки серыми в покое и давать кнопкам-иконкам подсказку.
- **Do** проверять каждый новый экран в светлой и тёмной теме.

### Don't:
- **Don't** заливать карточки и подсказки сплошным цветом: подсказка — синий тон 8% с рамкой 25%.
- **Don't** раскрашивать плитки компьютеров случайными цветами — одна сине-голубая плитка для всех.
- **Don't** выводить рекламу, промо и чужие ссылки; единственная внешняя ссылка кроме исходников — канал @stich_lab.
- **Don't** ставить тени в тёмной теме и тени темнее 4% на карточках в светлой.
- **Don't** писать интерфейс капсом и с восклицательными знаками.
