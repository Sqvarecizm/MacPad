MacPad

Background macOS Menu Bar utility built with Swift/SwiftUI for controlling system features via trackpad edge gestures — no Dock icon and no custom script editor.
https://img.shields.io/badge/platform-macOS-blue.svg
https://img.shields.io/badge/language-Swift-orange.svg
https://img.shields.io/badge/UI-SwiftUI-purple.svg
https://img.shields.io/badge/license-MIT-green.svg

🌍 Languages / Языки / اللغات

🇬🇧 English
🇷🇺 Русский
🇸🇦 العربية
🇬🇧 English

Features

🎯 Menu Bar agent — runs with LSUIElement and .accessory, keeping the Dock clean.
🖐 4 trackpad zones — interactive visualizer with configurable thresholds and actions for Top, Bottom, Left, and Right edges (Top and Bottom enabled by default).
🎛 System controls — output volume, keyboard backlight, screen brightness, mute toggle, media keys (Play/Pause, Next, Previous), and display sleep.
⚡ Low-level trackpad input — MultitouchSupport integration (dlopen, MTRegisterContactFrameCallbackWithRefcon), edge hold duration, sensitivity, step size, and ignore-mouse-press option.
🌐 Localization — EN, RU, and العربية (with full RTL layout support).
🎨 Branding & login item — custom Menu Bar icon (MacPadIcon / MacPad.png), AppIcon, and launch-at-login via ServiceManagement (SMAppService.mainApp).
Install from DMG

Download MacPad.dmg from the Releases page.
Open the disk image and drag MacPad.app into Applications.
Launch MacPad from Applications.
Enable launch at login from the popover or System Settings → General → Login Items.
First Launch & Permissions

⚠️ Gatekeeper (ad-hoc/unsigned build): if macOS blocks opening, go to System Settings → Privacy & Security and click Open Anyway, or run in Terminal:

bash
xattr -cr /Applications/MacPad.app
🔐 Accessibility: grant access in System Settings → Privacy & Security → Accessibility so global input monitoring works reliably.
Build from Source

Open the project in Xcode with MacPad.swift in the MacPad target.
Verify LSUIElement = YES and your Assets.xcassets entries (AppIcon and MacPadIcon / MacPad.png).
Create an Archive (Product → Archive) and package MacPad.app into MacPad.dmg if needed.
🇷🇺 Русский

Возможности

🎯 Скрытый агент в строке меню — работает через LSUIElement и .accessory, не появляется в Dock.
🖐 4 зоны трекпада — интерактивный визуализатор с настройкой порогов и действий для граней Верх, Низ, Лево и Право (по умолчанию активны верх и низ).
🎛 Системное управление — громкость, подсветка клавиатуры, яркость экрана, мут/звук, медиа-клавиши (Play/Pause, Next, Previous) и сон экрана.
⚡ Низкоуровневое чтение трекпада — интеграция с MultitouchSupport (dlopen, MTRegisterContactFrameCallbackWithRefcon), удержание на краю, чувствительность, шаг и игнорирование клика мыши.
🌐 Локализация — RU, EN и العربية (с поддержкой RTL).
🎨 Оформление и автозапуск — кастомная иконка (MacPadIcon / MacPad.png) в строке меню, системный AppIcon и автозапуск через ServiceManagement (SMAppService.mainApp).
Установка из DMG

Скачайте MacPad.dmg со страницы Releases.
Откройте образ и перетащите MacPad.app в папку Applications.
Запустите MacPad из Applications.
При необходимости включите автозапуск в поповере приложения или в System Settings → General → Login Items.
Первый запуск и разрешения

⚠️ Gatekeeper (неподписанная сборка): если macOS блокирует запуск, откройте System Settings → Privacy & Security и нажмите Open Anyway, либо выполните в Терминале:

bash
xattr -cr /Applications/MacPad.app
🔐 Доступность: для корректной работы глобальных событий и жестов выдайте разрешение в System Settings → Privacy & Security → Accessibility.
Сборка из исходников

Откройте проект в Xcode и поместите код в MacPad.swift.
Убедитесь, что в таргете MacPad включён LSUIElement = YES, подключены Assets.xcassets (AppIcon и MacPadIcon / MacPad.png).
Соберите Archive (Product → Archive) и при необходимости упакуйте MacPad.app в MacPad.dmg.
🇸🇦 العربية

المميزات

🎯 وكيل شريط القوائم — يعمل باستخدام LSUIElement و .accessory دون إظهار أيقونة في الـ Dock.
🖐 4 مناطق للوحة التتبع — مُصوِّر تفاعلي مع إعدادات قابلة للتخصيص للحواف: أعلى، أسفل، يسار، يمين (الحواف العلوية والسفلية مفعّلة افتراضيًا).
🎛 التحكم في النظام — مستوى الصوت، إضاءة لوحة المفاتيح، سطوع الشاشة، كتم/تشغيل الصوت، مفاتيح الوسائط (تشغيل/إيقاف، التالي، السابق)، وإطفاء الشاشة.
⚡ قراءة منخفضة المستوى للوحة التتبع — تكامل مع MultitouchSupport (dlopen، MTRegisterContactFrameCallbackWithRefcon)، مدة التثبيت على الحافة، الحساسية، حجم الخطوة، وتجاهل نقر الفأرة.
🌐 التعريب — العربية و RU و EN (مع دعم كامل لاتجاه RTL).
🎨 الهوية والتشغيل التلقائي — أيقونة مخصصة (MacPadIcon / MacPad.png) في شريط القوائم، و AppIcon، والتشغيل عند تسجيل الدخول عبر ServiceManagement (SMAppService.mainApp).
التثبيت من DMG

حمّل MacPad.dmg من صفحة Releases.
افتح صورة القرص واسحب MacPad.app إلى مجلد Applications.
شغّل MacPad من Applications.
فعّل التشغيل عند تسجيل الدخول من النافذة المنبثقة أو من System Settings → General → Login Items.
أول تشغيل والأذونات

⚠️ Gatekeeper (نسخة غير موقّعة): إذا منع macOS التشغيل، افتح System Settings → Privacy & Security واضغط Open Anyway، أو نفّذ في الطرفية:

bash
xattr -cr /Applications/MacPad.app
🔐 إمكانية الوصول: امنح الإذن في System Settings → Privacy & Security → Accessibility لضمان عمل مراقبة الإدخال العالمية بشكل صحيح.
البناء من المصدر

افتح المشروع في Xcode مع وضع الكود في MacPad.swift.
تأكد من تفعيل LSUIElement = YES في هدف MacPad، وربط Assets.xcassets (AppIcon و MacPadIcon / MacPad.png).
أنشئ Archive (Product → Archive) وحزّم MacPad.app داخل MacPad.dmg عند الحاجة.
📸 Preview

<!-- Add screenshots / GIFs here -->
Menu Bar Popover	Zones Visualizer
screenshot	screenshot
🤝 Contributing

Contributions, issues, and feature requests are welcome! Feel free to open an issue or submit a pull request.

📄 License

This project is licensed under the MIT License — see the LICENSE file for details.

<p align="center"> <b>MacPad</b> — Trackpad gestures, <i>refined</i>. </p>
