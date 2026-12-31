MacPad
RU: Фоновое macOS MenuBar-приложение на Swift/SwiftUI для управления системными функциями с помощью жестов по краям трекпада — без иконки в Dock и без кастомного редактора скриптов.
EN: Background macOS Menu Bar utility built with Swift/SwiftUI for controlling system features via trackpad edge gestures — no Dock icon and no custom script editor.
Русский
Возможности
• Скрытый агент в строке меню: работает через LSUIElement и .accessory без появления в Dock.
• 4 зоны трекпада: интерактивный визуализатор с настройкой порогов и действий для граней Верх, Низ, Лево и Право (по умолчанию активны верх и низ).
• Системное управление: громкость, подсветка клавиатуры, яркость экрана, мут/звук, медиа-клавиши (Play/Pause, Next, Previous) и сон экрана.
• Низкоуровневое чтение трекпада: интеграция с MultitouchSupport (dlopen, MTRegisterContactFrameCallbackWithRefcon), удержание на краю, чувствительность, шаг и игнорирование клика мыши.
• Локализация: RU, EN и العربية (с поддержкой RTL).
• Оформление и автозапуск: кастомная иконка (MacPadIcon / MacPad.png) в строке меню, системный AppIcon и автозапуск через ServiceManagement (SMAppService.mainApp).
Установка из DMG
1. Скачайте MacPad.dmg со страницы Releases.
2. Откройте образ и перетащите MacPad.app в папку Applications.
3. Запустите MacPad из Applications.
4. При необходимости включите автозапуск в поповере приложения или в System Settings → General → Login Items.
Первый запуск и разрешения
• Gatekeeper (неподписанная сборка): если macOS блокирует запуск, откройте System Settings → Privacy & Security и нажмите Open Anyway (или выполните в Терминале xattr -cr /Applications/MacPad.app).
• Доступность: для корректной работы глобальных событий и жестов выдайте разрешение в System Settings → Privacy & Security → Accessibility.
Сборка из исходников
1. Откройте проект в Xcode и поместите код в MacPad.swift.
2. Убедитесь, что в таргете MacPad включён LSUIElement (YES), подключены Assets.xcassets (AppIcon и MacPadIcon / MacPad.png).
3. Соберите Archive (Product → Archive) и при необходимости упакуйте MacPad.app в MacPad.dmg.
English
Features
• Menu Bar agent: runs with LSUIElement and .accessory without cluttering the Dock.
• 4 trackpad zones: interactive visualizer with configurable thresholds and actions for Top, Bottom, Left, and Right edges (Top and Bottom enabled by default).
• System controls: output volume, keyboard backlight, screen brightness, mute toggle, media keys (Play/Pause, Next, Previous), and display sleep.
• Low-level trackpad input: MultitouchSupport integration (dlopen, MTRegisterContactFrameCallbackWithRefcon), edge hold duration, sensitivity, step size, and ignore-mouse-press option.
• Localization: RU, EN, and العربية (including RTL layout support).
• Branding & login item: custom Menu Bar icon (MacPadIcon / MacPad.png), AppIcon, and launch-at-login support via ServiceManagement (SMAppService.mainApp).
Install from DMG
1. Download MacPad.dmg from Releases.
2. Open the disk image and drag MacPad.app into Applications.
3. Launch MacPad from Applications.
4. Enable launch at login from the popover or System Settings → General → Login Items.
First Launch & Permissions
• Gatekeeper (ad-hoc/unsigned build): if macOS blocks opening, go to System Settings → Privacy & Security and click Open Anyway (or run xattr -cr /Applications/MacPad.app in Terminal).
• Accessibility: grant access in System Settings → Privacy & Security → Accessibility so global input monitoring works reliably.
Build from Source
1. Open the project in Xcode with MacPad.swift in the MacPad target.
2. Verify LSUIElement (YES) and your Assets.xcassets entries (AppIcon and MacPadIcon / MacPad.png).
3. Create an Archive (Product → Archive) and package MacPad.app into MacPad.dmg if needed.
