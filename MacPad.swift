import SwiftUI
import AppKit
import Combine
import CoreAudio
import AudioToolbox
import IOKit.hidsystem
import ServiceManagement
import Darwin

// MARK: - Локализация (RU / EN / AR)

enum AppLanguage: String, CaseIterable, Identifiable {
    case ru
    case en
    case ar

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .ru: return "RU"
        case .en: return "EN"
        case .ar: return "العربية"
        }
    }

    var layoutDirection: LayoutDirection {
        self == .ar ? .rightToLeft : .leftToRight
    }
}

struct Strings {
    let lang: AppLanguage

    var appActive: String {
        switch lang {
        case .ru: return "MacPad активен"
        case .en: return "MacPad Active"
        case .ar: return "MacPad نشط"
        }
    }

    var trackpadStatusPrefix: String {
        switch lang {
        case .ru: return "Трекпад"
        case .en: return "Trackpad"
        case .ar: return "لوحة اللمس"
        }
    }

    var zoneEditorTitle: String {
        switch lang {
        case .ru: return "Зоны трекпада"
        case .en: return "Trackpad Zones"
        case .ar: return "مناطق لوحة اللمس"
        }
    }

    var topEdge: String {
        switch lang {
        case .ru: return "Верх"
        case .en: return "Top"
        case .ar: return "الأعلى"
        }
    }

    var bottomEdge: String {
        switch lang {
        case .ru: return "Низ"
        case .en: return "Bottom"
        case .ar: return "الأسفل"
        }
    }

    var leftEdge: String {
        switch lang {
        case .ru: return "Лево"
        case .en: return "Left"
        case .ar: return "اليسار"
        }
    }

    var rightEdge: String {
        switch lang {
        case .ru: return "Право"
        case .en: return "Right"
        case .ar: return "اليمين"
        }
    }

    var actionNone: String {
        switch lang {
        case .ru: return "Ничего"
        case .en: return "None"
        case .ar: return "لا شيء"
        }
    }

    var actionVolume: String {
        switch lang {
        case .ru: return "Громкость"
        case .en: return "Volume"
        case .ar: return "الصوت"
        }
    }

    var actionKeyboardBacklight: String {
        switch lang {
        case .ru: return "Подсветка клавы"
        case .en: return "Keyboard"
        case .ar: return "إضاءة اللوحة"
        }
    }

    var actionScreenBrightness: String {
        switch lang {
        case .ru: return "Яркость экрана"
        case .en: return "Brightness"
        case .ar: return "سطوع الشاشة"
        }
    }

    var actionMuteToggle: String {
        switch lang {
        case .ru: return "Мут / Звук"
        case .en: return "Mute / Unmute"
        case .ar: return "كتم / تشغيل الصوت"
        }
    }

    var actionPlayPause: String {
        switch lang {
        case .ru: return "Play / Pause"
        case .en: return "Play / Pause"
        case .ar: return "تشغيل / إيقاف"
        }
    }

    var actionNextTrack: String {
        switch lang {
        case .ru: return "След. трек"
        case .en: return "Next Track"
        case .ar: return "التالي"
        }
    }

    var actionPreviousTrack: String {
        switch lang {
        case .ru: return "Пред. трек"
        case .en: return "Prev Track"
        case .ar: return "السابق"
        }
    }

    var actionLockDisplay: String {
        switch lang {
        case .ru: return "Сон экрана"
        case .en: return "Display Sleep"
        case .ar: return "إطفاء الشاشة"
        }
    }

    var useMultitouch: String {
        switch lang {
        case .ru: return "Координаты трекпада"
        case .en: return "Trackpad coordinates"
        case .ar: return "إحداثيات لوحة اللمس"
        }
    }

    var ignoreMouseDown: String {
        switch lang {
        case .ru: return "Игнор при клике мыши"
        case .en: return "Ignore mouse press"
        case .ar: return "تجاهل عند الضغط"
        }
    }

    var hudToggle: String {
        switch lang {
        case .ru: return "HUD остров"
        case .en: return "HUD island"
        case .ar: return "مؤشر الجزيرة"
        }
    }

    var mutedSubtitle: String {
        switch lang {
        case .ru: return "Без звука"
        case .en: return "Muted"
        case .ar: return "مكتوم"
        }
    }

    var unmutedSubtitle: String {
        switch lang {
        case .ru: return "Звук вкл."
        case .en: return "Unmuted"
        case .ar: return "مفعل"
        }
    }

    var launchAtLogin: String {
        switch lang {
        case .ru: return "Автозапуск"
        case .en: return "Launch at login"
        case .ar: return "التشغيل التلقائي"
        }
    }

    var edgeHoldLabel: String {
        switch lang {
        case .ru: return "Удержание на краю"
        case .en: return "Edge hold"
        case .ar: return "الثبات على الحافة"
        }
    }

    var sensitivityLabel: String {
        switch lang {
        case .ru: return "Чувствительность"
        case .en: return "Sensitivity"
        case .ar: return "الحساسية"
        }
    }

    var stepLabel: String {
        switch lang {
        case .ru: return "Шаг"
        case .en: return "Step"
        case .ar: return "الخطوة"
        }
    }

    var restartTrackpad: String {
        switch lang {
        case .ru: return "Перезапуск"
        case .en: return "Restart"
        case .ar: return "إعادة تشغيل"
        }
    }

    var quitApp: String {
        switch lang {
        case .ru: return "Выйти"
        case .en: return "Quit"
        case .ar: return "إنهاء"
        }
    }

    var readyStatus: String {
        switch lang {
        case .ru: return "Готово"
        case .en: return "Ready"
        case .ar: return "جاهز"
        }
    }

    func statusText(_ action: ZoneAction, percent: Int? = nil, fallback: Bool = false) -> String {
        let suffix = fallback ? (lang == .ar ? " · بديل" : " · fallback") : ""
        if let percent {
            return "\(action.label(using: self)) \(percent)%\(suffix)"
        }
        return "\(action.label(using: self))\(suffix)"
    }
}

// MARK: - Автозапуск (ServiceManagement)

enum LaunchAtLogin {
    static var isEnabled: Bool {
        SMAppService.mainApp.status == .enabled
    }

    static func setEnabled(_ enabled: Bool) throws {
        if enabled {
            try SMAppService.mainApp.register()
        } else {
            try SMAppService.mainApp.unregister()
        }
    }
}

// MARK: - Действия и зоны

enum ZoneAction: String, CaseIterable, Identifiable {
    case none
    case volume
    case keyboardBacklight
    case screenBrightness
    case muteToggle
    case playPause
    case nextTrack
    case previousTrack
    case lockDisplay

    var id: String { rawValue }

    var isDiscrete: Bool {
        switch self {
        case .muteToggle, .playPause, .nextTrack, .previousTrack, .lockDisplay:
            return true
        case .none, .volume, .keyboardBacklight, .screenBrightness:
            return false
        }
    }

    func label(using s: Strings) -> String {
        switch self {
        case .none: return s.actionNone
        case .volume: return s.actionVolume
        case .keyboardBacklight: return s.actionKeyboardBacklight
        case .screenBrightness: return s.actionScreenBrightness
        case .muteToggle: return s.actionMuteToggle
        case .playPause: return s.actionPlayPause
        case .nextTrack: return s.actionNextTrack
        case .previousTrack: return s.actionPreviousTrack
        case .lockDisplay: return s.actionLockDisplay
        }
    }
}

enum EdgeKind: String, CaseIterable {
    case top
    case bottom
    case left
    case right
    case none
}

// MARK: - Настройки (AppStorage)

enum AppSettingsKeys {
    static let language = "macpad.language"
    static let isEnabled = "macpad.isEnabled"
    static let hudEnabled = "macpad.hudEnabled"

    static let topEnabled = "macpad.top.enabled"
    static let bottomEnabled = "macpad.bottom.enabled"
    static let leftEnabled = "macpad.left.enabled"
    static let rightEnabled = "macpad.right.enabled"

    static let topAction = "macpad.top.action"
    static let bottomAction = "macpad.bottom.action"
    static let leftAction = "macpad.left.action"
    static let rightAction = "macpad.right.action"

    static let topThreshold = "macpad.top.threshold"       // 0.75 ... 0.99
    static let bottomThreshold = "macpad.bottom.threshold" // 0.01 ... 0.25
    static let leftThreshold = "macpad.left.threshold"     // 0.01 ... 0.25
    static let rightThreshold = "macpad.right.threshold"   // 0.75 ... 0.99

    static let edgeHoldDuration = "macpad.edgeHoldDuration"
    static let sensitivity = "macpad.sensitivity"
    static let stepAmount = "macpad.stepAmount"
    static let ignoreWhenMouseDown = "macpad.ignoreWhenMouseDown"
    static let useMultitouchY = "macpad.useMultitouchY"
}

@MainActor
final class MacPadStore: ObservableObject {
    @AppStorage(AppSettingsKeys.language) var languageRaw: String = AppLanguage.ru.rawValue
    @AppStorage(AppSettingsKeys.isEnabled) var isEnabled: Bool = true
    @AppStorage(AppSettingsKeys.hudEnabled) var hudEnabled: Bool = true

    // Изначально включены только Верх и Низ
    @AppStorage(AppSettingsKeys.topEnabled) var topEnabled: Bool = true
    @AppStorage(AppSettingsKeys.bottomEnabled) var bottomEnabled: Bool = true
    @AppStorage(AppSettingsKeys.leftEnabled) var leftEnabled: Bool = false
    @AppStorage(AppSettingsKeys.rightEnabled) var rightEnabled: Bool = false

    @AppStorage(AppSettingsKeys.topAction) var topActionRaw: String = ZoneAction.volume.rawValue
    @AppStorage(AppSettingsKeys.bottomAction) var bottomActionRaw: String = ZoneAction.keyboardBacklight.rawValue
    @AppStorage(AppSettingsKeys.leftAction) var leftActionRaw: String = ZoneAction.screenBrightness.rawValue
    @AppStorage(AppSettingsKeys.rightAction) var rightActionRaw: String = ZoneAction.playPause.rawValue

    @AppStorage(AppSettingsKeys.topThreshold) var topThreshold: Double = 0.90
    @AppStorage(AppSettingsKeys.bottomThreshold) var bottomThreshold: Double = 0.10
    @AppStorage(AppSettingsKeys.leftThreshold) var leftThreshold: Double = 0.10
    @AppStorage(AppSettingsKeys.rightThreshold) var rightThreshold: Double = 0.90

    @AppStorage(AppSettingsKeys.edgeHoldDuration) var edgeHoldDuration: Double = 0.10
    @AppStorage(AppSettingsKeys.sensitivity) var sensitivity: Double = 0.12
    @AppStorage(AppSettingsKeys.stepAmount) var stepAmount: Double = 0.05
    @AppStorage(AppSettingsKeys.ignoreWhenMouseDown) var ignoreWhenMouseDown: Bool = true
    @AppStorage(AppSettingsKeys.useMultitouchY) var useMultitouchY: Bool = true

    @Published var lastEdge: EdgeKind = .none
    @Published var lastTouchX: Double = 0.5
    @Published var lastTouchY: Double = 0.5
    @Published var activeTouchesCount: Int = 0
    @Published var multitouchStatus: String = "—"
    @Published var lastVolume: Float = 0.5
    @Published var isMuted: Bool = false
    @Published var lastKeyboardBrightness: Float = 0.5
    @Published var lastScreenBrightness: Float = 0.7
    @Published var statusMessage: String = "Готово"
    @Published var launchAtLoginEnabled: Bool = LaunchAtLogin.isEnabled
    @Published var launchAtLoginError: String? = nil

    var language: AppLanguage {
        get { AppLanguage(rawValue: languageRaw) ?? .ru }
        set { languageRaw = newValue.rawValue }
    }

    var strings: Strings { Strings(lang: language) }

    var topAction: ZoneAction {
        get { ZoneAction(rawValue: topActionRaw) ?? .volume }
        set { topActionRaw = newValue.rawValue }
    }

    var bottomAction: ZoneAction {
        get { ZoneAction(rawValue: bottomActionRaw) ?? .keyboardBacklight }
        set { bottomActionRaw = newValue.rawValue }
    }

    var leftAction: ZoneAction {
        get { ZoneAction(rawValue: leftActionRaw) ?? .screenBrightness }
        set { leftActionRaw = newValue.rawValue }
    }

    var rightAction: ZoneAction {
        get { ZoneAction(rawValue: rightActionRaw) ?? .playPause }
        set { rightActionRaw = newValue.rawValue }
    }

    func action(for edge: EdgeKind) -> ZoneAction {
        switch edge {
        case .top: return topAction
        case .bottom: return bottomAction
        case .left: return leftAction
        case .right: return rightAction
        case .none: return .none
        }
    }

    func setLaunchAtLogin(_ enabled: Bool) {
        do {
            try LaunchAtLogin.setEnabled(enabled)
            launchAtLoginEnabled = LaunchAtLogin.isEnabled
            launchAtLoginError = nil
        } catch {
            launchAtLoginEnabled = LaunchAtLogin.isEnabled
            launchAtLoginError = error.localizedDescription
        }
    }
}

// MARK: - Dynamic Island HUD (чёрная капсула из-под чёлки)

struct HUDPayload: Equatable {
    let title: String
    let subtitle: String?
    let symbolName: String
    let progress: Double? // 0...1 для шкалы, nil для дискретных действий
    let accentColor: Color
}

@MainActor
private final class HUDViewModel: ObservableObject {
    @Published var payload: HUDPayload
    @Published var isPresented: Bool = false

    init(payload: HUDPayload) {
        self.payload = payload
    }
}

private struct IslandHUDView: View {
    @ObservedObject var vm: HUDViewModel

    var body: some View {
        let p = vm.payload

        HStack(spacing: 10) {
            Image(systemName: p.symbolName)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(p.accentColor)
                .frame(width: 20)

            Text(p.title)
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(.white)
                .lineLimit(1)

            Spacer(minLength: 6)

            if let progress = p.progress {
                let clamped = progress.clamped(to: 0...1)
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule()
                            .fill(Color.white.opacity(0.18))
                        Capsule()
                            .fill(p.accentColor)
                            .frame(width: max(4, geo.size.width * clamped))
                    }
                }
                .frame(width: 84, height: 5)

                Text("\(Int(round(clamped * 100)))%")
                    .font(.system(size: 11, weight: .semibold, design: .monospaced))
                    .foregroundStyle(.white.opacity(0.88))
                    .frame(width: 36, alignment: .trailing)
            } else if let subtitle = p.subtitle {
                Text(subtitle)
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(.white.opacity(0.78))
                    .lineLimit(1)
            }
        }
        .padding(.horizontal, 14)
        .frame(width: 340, height: 42)
        .background(
            Capsule(style: .continuous)
                .fill(Color.black)
                .overlay(
                    Capsule(style: .continuous)
                        .stroke(Color.white.opacity(0.14), lineWidth: 1)
                )
        )
        .shadow(color: Color.black.opacity(0.55), radius: 14, y: 6)
        .offset(y: vm.isPresented ? 0 : -46)
        .scaleEffect(x: vm.isPresented ? 1.0 : 0.86, y: vm.isPresented ? 1.0 : 0.65, anchor: .top)
        .opacity(vm.isPresented ? 1.0 : 0.0)
        .animation(.spring(response: 0.34, dampingFraction: 0.82), value: vm.isPresented)
    }
}

@MainActor
final class HUDController {
    static let shared = HUDController()

    private let panelSize = NSSize(width: 360, height: 64)
    private var panel: NSPanel?
    private var viewModel: HUDViewModel?
    private var hideWorkItem: DispatchWorkItem?
    private var cleanupWorkItem: DispatchWorkItem?

    private init() {}

    func show(_ payload: HUDPayload, duration: TimeInterval = 1.35) {
        cleanupWorkItem?.cancel()
        cleanupWorkItem = nil
        hideWorkItem?.cancel()
        hideWorkItem = nil

        let panel = ensurePanel()
        let vm = ensureViewModel(initial: payload)
        vm.payload = payload

        positionPanelAtNotch(panel)
        panel.orderFrontRegardless()

        if !vm.isPresented {
            DispatchQueue.main.async {
                vm.isPresented = true
            }
        }

        let work = DispatchWorkItem { [weak self] in
            self?.hide()
        }
        hideWorkItem = work
        DispatchQueue.main.asyncAfter(deadline: .now() + duration, execute: work)
    }

    func hide() {
        hideWorkItem?.cancel()
        hideWorkItem = nil

        guard let vm = viewModel, let panel else { return }
        vm.isPresented = false

        let cleanup = DispatchWorkItem { [weak panel] in
            panel?.orderOut(nil)
        }
        cleanupWorkItem = cleanup
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35, execute: cleanup)
    }

    private func ensureViewModel(initial: HUDPayload) -> HUDViewModel {
        if let viewModel { return viewModel }
        let vm = HUDViewModel(payload: initial)
        viewModel = vm
        return vm
    }

    private func ensurePanel() -> NSPanel {
        if let panel { return panel }

        let vm = ensureViewModel(initial: HUDPayload(
            title: "MacPad",
            subtitle: nil,
            symbolName: "sparkles",
            progress: nil,
            accentColor: .orange
        ))

        let p = NSPanel(
            contentRect: NSRect(origin: .zero, size: panelSize),
            styleMask: [.borderless, .nonactivatingPanel],
            backing: .buffered,
            defer: false
        )
        p.level = .statusBar
        p.isOpaque = false
        p.backgroundColor = .clear
        p.hasShadow = false
        p.ignoresMouseEvents = true
        p.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary]

        let hosting = NSHostingView(rootView: IslandHUDView(vm: vm))
        hosting.frame = NSRect(origin: .zero, size: panelSize)
        hosting.wantsLayer = true
        hosting.layer?.backgroundColor = NSColor.clear.cgColor
        p.contentView = hosting

        panel = p
        return p
    }

    private func positionPanelAtNotch(_ panel: NSPanel) {
        let mouseLoc = NSEvent.mouseLocation
        let screen = NSScreen.screens.first(where: { NSMouseInRect(mouseLoc, $0.frame, false) })
            ?? NSScreen.main
            ?? NSScreen.screens.first
        guard let screen else { return }

        let frame = screen.frame
        let topInset: CGFloat
        if #available(macOS 12.0, *) {
            topInset = max(screen.safeAreaInsets.top, 6)
        } else {
            topInset = 6
        }

        let x = frame.midX - panelSize.width / 2
        let y = frame.maxY - topInset - panelSize.height + 6
        panel.setFrame(NSRect(x: x, y: y, width: panelSize.width, height: panelSize.height), display: false)
    }
}

// MARK: - Приватный MultitouchSupport (dlopen обёртка)

private nonisolated struct MTPoint {
    var x: Float
    var y: Float
}

private nonisolated struct MTFinger {
    var frame: Int32
    var timestamp: Double
    var identifier: Int32
    var state: UInt32
    var fingerNum: Int32
    var handId: Int32
    var normalized: MTPoint
    var size: Float
    var zero1: Int32
    var angle: Float
    var majorAxis: Float
    var minorAxis: Float
    var mm: MTPoint
    var zero2: Int32
    var zero3: Int32
    var density: Float
}

private typealias MTDeviceRef = UnsafeMutableRawPointer
private typealias MTContactCallbackFunction = @convention(c) (
    UnsafeMutableRawPointer?,
    UnsafeMutableRawPointer?,
    Int32,
    Double,
    Int32,
    UnsafeMutableRawPointer?
) -> Int32

private nonisolated let contactCallbackWithRefcon: MTContactCallbackFunction = { _, rawData, numFingers, _, _, refcon in
    guard let rawData, numFingers > 0 else { return 0 }
    let fingers = rawData.assumingMemoryBound(to: MTFinger.self)
    if let refcon {
        let bridge = Unmanaged<MultitouchBridge>.fromOpaque(refcon).takeUnretainedValue()
        bridge.processContacts(data: fingers, count: Int(numFingers))
    } else {
        MultitouchBridge.shared.processContacts(data: fingers, count: Int(numFingers))
    }
    return 0
}

private nonisolated final class MultitouchBridge {
    static let shared = MultitouchBridge()

    private var handle: UnsafeMutableRawPointer?
    private var devices: [MTDeviceRef] = []
    private var isRunning = false
    private var usedWithRefcon = false

    private var createListFn: (@convention(c) () -> Unmanaged<CFArray>?)?
    private var registerCallbackFn: (@convention(c) (MTDeviceRef?, MTContactCallbackFunction?, UnsafeMutableRawPointer?) -> Void)?
    private var unregisterCallbackFn: (@convention(c) (MTDeviceRef?, MTContactCallbackFunction?) -> Void)?
    private var registerWithRefconFn: (@convention(c) (MTDeviceRef?, MTContactCallbackFunction?, UnsafeMutableRawPointer?) -> Void)?
    private var unregisterWithRefconFn: (@convention(c) (MTDeviceRef?, MTContactCallbackFunction?) -> Void)?
    private var startFn: (@convention(c) (MTDeviceRef?, Int32) -> Int32)?
    private var stopFn: (@convention(c) (MTDeviceRef?) -> Int32)?

    private let lock = NSLock()
    private var latestTouches: [(id: Int32, x: Double, y: Double, active: Bool)] = []
    private var onFrameUpdate: (@Sendable (Int, Double, Double, Bool) -> Void)?

    private init() {
        loadSymbols()
    }

    deinit {
        stop()
    }

    private func loadSymbols() {
        let path = "/System/Library/PrivateFrameworks/MultitouchSupport.framework/MultitouchSupport"
        guard let h = dlopen(path, RTLD_LAZY) else { return }
        handle = h

        func sym<T>(_ name: String) -> T? {
            guard let ptr = dlsym(h, name) else { return nil }
            return unsafeBitCast(ptr, to: T.self)
        }

        createListFn = sym("MTDeviceCreateList")
        registerCallbackFn = sym("MTRegisterContactFrameCallback")
        unregisterCallbackFn = sym("MTUnregisterContactFrameCallback")
        registerWithRefconFn = sym("MTRegisterContactFrameCallbackWithRefcon")
        unregisterWithRefconFn = sym("MTUnregisterContactFrameCallbackWithRefcon")
        startFn = sym("MTDeviceStart")
        stopFn = sym("MTDeviceStop")
    }

    @discardableResult
    func start(onFrameUpdate: @escaping @Sendable (Int, Double, Double, Bool) -> Void) -> String {
        stop()

        guard handle != nil,
              let createListFn,
              let startFn,
              (registerWithRefconFn != nil || registerCallbackFn != nil) else {
            return "N/A"
        }

        guard let cfArray = createListFn()?.takeRetainedValue() else {
            return "No device"
        }

        lock.lock()
        self.onFrameUpdate = onFrameUpdate
        lock.unlock()

        let count = CFArrayGetCount(cfArray)
        guard count > 0 else {
            return "0 devices"
        }

        let refcon = Unmanaged.passUnretained(self).toOpaque()
        var startedCount = 0
        usedWithRefcon = (registerWithRefconFn != nil)

        for i in 0..<count {
            guard let rawPtr = CFArrayGetValueAtIndex(cfArray, i) else { continue }
            let device = UnsafeMutableRawPointer(mutating: rawPtr)
            devices.append(device)

            if let registerWithRefconFn {
                registerWithRefconFn(device, contactCallbackWithRefcon, refcon)
            } else {
                registerCallbackFn?(device, contactCallbackWithRefcon, refcon)
            }

            if startFn(device, 0) == 0 {
                startedCount += 1
            }
        }

        isRunning = startedCount > 0
        return startedCount > 0 ? "\(startedCount)/\(count)" : "Error"
    }

    func stop() {
        lock.lock()
        onFrameUpdate = nil
        lock.unlock()

        guard isRunning || !devices.isEmpty else { return }
        for device in devices {
            if usedWithRefcon {
                unregisterWithRefconFn?(device, contactCallbackWithRefcon)
            } else {
                unregisterCallbackFn?(device, contactCallbackWithRefcon)
            }
            _ = stopFn?(device)
        }
        devices.removeAll()
        isRunning = false
        usedWithRefcon = false
    }

    func snapshotTouches() -> [(id: Int32, x: Double, y: Double, active: Bool)] {
        lock.lock()
        defer { lock.unlock() }
        return latestTouches
    }

    fileprivate func processContacts(data: UnsafeMutablePointer<MTFinger>, count: Int) {
        var parsed: [(id: Int32, x: Double, y: Double, active: Bool)] = []
        parsed.reserveCapacity(count)

        for i in 0..<count {
            let f = data[i]
            let isActive = f.state >= 4 && f.state <= 6
            let x = Double(f.normalized.x).clamped(to: 0...1)
            let y = Double(f.normalized.y).clamped(to: 0...1)
            parsed.append((id: f.identifier, x: x, y: y, active: isActive))
        }

        let active = parsed.filter { $0.active }
        let avgX = active.isEmpty ? 0.5 : active.map(\.x).reduce(0, +) / Double(active.count)
        let avgY = active.isEmpty ? 0.5 : active.map(\.y).reduce(0, +) / Double(active.count)

        lock.lock()
        latestTouches = parsed
        let cb = onFrameUpdate
        lock.unlock()

        cb?(active.count, avgX, avgY, !active.isEmpty)
    }
}

// MARK: - Системное управление

enum SystemControls {
    private static var coreBrightnessLoaded: Bool = {
        let path = "/System/Library/PrivateFrameworks/CoreBrightness.framework/CoreBrightness"
        return dlopen(path, RTLD_LAZY) != nil
    }()

    private static var displayServicesHandle: UnsafeMutableRawPointer? = {
        let path = "/System/Library/PrivateFrameworks/DisplayServices.framework/DisplayServices"
        return dlopen(path, RTLD_LAZY)
    }()

    private static var setBrightnessFn: (@convention(c) (UInt32, Float) -> Int32)? = {
        guard let h = displayServicesHandle, let ptr = dlsym(h, "DisplayServicesSetBrightness") else { return nil }
        return unsafeBitCast(ptr, to: (@convention(c) (UInt32, Float) -> Int32).self)
    }()

    private static var getBrightnessFn: (@convention(c) (UInt32, UnsafeMutablePointer<Float>) -> Int32)? = {
        guard let h = displayServicesHandle, let ptr = dlsym(h, "DisplayServicesGetBrightness") else { return nil }
        return unsafeBitCast(ptr, to: (@convention(c) (UInt32, UnsafeMutablePointer<Float>) -> Int32).self)
    }()

    static func defaultOutputDeviceID() -> AudioDeviceID? {
        var deviceID = AudioDeviceID(0)
        var size = UInt32(MemoryLayout<AudioDeviceID>.size)
        var address = AudioObjectPropertyAddress(
            mSelector: kAudioHardwarePropertyDefaultOutputDevice,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: kAudioObjectPropertyElementMain
        )
        let status = AudioObjectGetPropertyData(
            AudioObjectID(kAudioObjectSystemObject),
            &address,
            0,
            nil,
            &size,
            &deviceID
        )
        return status == noErr ? deviceID : nil
    }

    static func getOutputVolume() -> Float? {
        guard let deviceID = defaultOutputDeviceID() else { return nil }
        var volume = Float32(0)
        var size = UInt32(MemoryLayout<Float32>.size)
        var address = AudioObjectPropertyAddress(
            mSelector: kAudioHardwareServiceDeviceProperty_VirtualMainVolume,
            mScope: kAudioObjectPropertyScopeOutput,
            mElement: kAudioObjectPropertyElementMain
        )
        let status = AudioObjectGetPropertyData(deviceID, &address, 0, nil, &size, &volume)
        if status == noErr { return volume }

        let script = NSAppleScript(source: "output volume of (get volume settings)")
        var error: NSDictionary?
        guard let descriptor = script?.executeAndReturnError(&error) else { return nil }
        return max(0.0, min(1.0, Float(descriptor.int32Value) / 100.0))
    }

    static func setOutputVolume(_ value: Float) {
        let clamped = max(0.0, min(1.0, value))
        guard let deviceID = defaultOutputDeviceID() else {
            setVolumeViaAppleScript(clamped)
            return
        }
        var mutableValue = clamped
        let size = UInt32(MemoryLayout<Float32>.size)
        var address = AudioObjectPropertyAddress(
            mSelector: kAudioHardwareServiceDeviceProperty_VirtualMainVolume,
            mScope: kAudioObjectPropertyScopeOutput,
            mElement: kAudioObjectPropertyElementMain
        )
        let status = AudioObjectSetPropertyData(deviceID, &address, 0, nil, size, &mutableValue)
        if status != noErr {
            setVolumeViaAppleScript(clamped)
        }
    }

    static func adjustVolume(by delta: Float) -> (value: Float, appliedToSystem: Bool) {
        let current = getOutputVolume() ?? 0.5
        let next = max(0.0, min(1.0, current + delta))
        setOutputVolume(next)
        return (next, true)
    }

    private static func setVolumeViaAppleScript(_ value: Float) {
        let percent = Int(round(max(0.0, min(1.0, value)) * 100))
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/usr/bin/osascript")
        process.arguments = ["-e", "set volume output volume \(percent)"]
        try? process.run()
    }

    static func toggleMute(fallbackMuted: Bool) -> (muted: Bool, appliedToSystem: Bool) {
        guard let deviceID = defaultOutputDeviceID() else {
            let next = !fallbackMuted
            let process = Process()
            process.executableURL = URL(fileURLWithPath: "/usr/bin/osascript")
            process.arguments = ["-e", "set volume output muted \(next ? "true" : "false")"]
            try? process.run()
            return (next, true)
        }

        var muted: UInt32 = fallbackMuted ? 1 : 0
        var size = UInt32(MemoryLayout<UInt32>.size)
        var address = AudioObjectPropertyAddress(
            mSelector: kAudioDevicePropertyMute,
            mScope: kAudioObjectPropertyScopeOutput,
            mElement: kAudioObjectPropertyElementMain
        )
        if AudioObjectGetPropertyData(deviceID, &address, 0, nil, &size, &muted) == noErr {
            var next: UInt32 = muted == 0 ? 1 : 0
            if AudioObjectSetPropertyData(deviceID, &address, 0, nil, size, &next) == noErr {
                return (next != 0, true)
            }
        }
        return (!fallbackMuted, false)
    }

    static func adjustKeyboardBrightness(by delta: Float, fallbackCurrent: Float) -> (value: Float, appliedToSystem: Bool) {
        let next = max(0.0, min(1.0, fallbackCurrent + delta))
        guard coreBrightnessLoaded,
              let clientClass = NSClassFromString("BrightnessSystemClient") as? NSObject.Type else {
            return (next, false)
        }
        let client = clientClass.init()
        let setSel = NSSelectorFromString("setProperty:forKey:")
        guard client.responds(to: setSel) else { return (next, false) }

        for key in ["KeyboardBacklightBrightness", "KeyboardBrightness"] {
            if client.perform(setSel, with: NSNumber(value: next), with: key as NSString) != nil {
                return (next, true)
            }
        }
        return (next, false)
    }

    static func adjustScreenBrightness(by delta: Float, fallbackCurrent: Float) -> (value: Float, appliedToSystem: Bool) {
        let displayID = CGMainDisplayID()
        var current = fallbackCurrent
        if let getBrightnessFn {
            var sysVal: Float = fallbackCurrent
            if getBrightnessFn(displayID, &sysVal) == 0 {
                current = sysVal
            }
        }
        let next = max(0.0, min(1.0, current + delta))
        if let setBrightnessFn, setBrightnessFn(displayID, next) == 0 {
            return (next, true)
        }
        return (next, false)
    }

    static func sendMediaKey(_ keyType: Int32) {
        func post(keyDown: Bool) {
            let event = NSEvent.otherEvent(
                with: .systemDefined,
                location: .zero,
                modifierFlags: keyDown ? NSEvent.ModifierFlags(rawValue: 0x0a00) : NSEvent.ModifierFlags(rawValue: 0x0b00),
                timestamp: 0,
                windowNumber: 0,
                context: nil,
                subtype: 8,
                data1: Int((keyType << 16) | ((keyDown ? 0x0a : 0x0b) << 8)),
                data2: -1
            )
            event?.cgEvent?.post(tap: .cghidEventTap)
        }
        post(keyDown: true)
        post(keyDown: false)
    }

    static func sleepDisplay() {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/usr/bin/pmset")
        process.arguments = ["displaysleepnow"]
        try? process.run()
    }
}

// MARK: - Движок жестов

@MainActor
final class GestureEngine: ObservableObject {
    private let store: MacPadStore
    private var globalMonitor: Any?
    private var localMonitor: Any?
    private var didStart = false

    private var lastPosByID: [Int32: (x: Double, y: Double)] = [:]
    private var accumulatedDelta: Double = 0
    private var lastActiveEdge: EdgeKind = .none
    private var edgeEnterTime: CFTimeInterval = 0
    private var lastDiscreteFireTime: CFTimeInterval = 0
    private var lastUIUpdateTime: CFTimeInterval = 0

    init(store: MacPadStore) {
        self.store = store
    }

    deinit {
        let global = globalMonitor
        let local = localMonitor
        MultitouchBridge.shared.stop()
        if global != nil || local != nil {
            DispatchQueue.main.async {
                if let global { NSEvent.removeMonitor(global) }
                if let local { NSEvent.removeMonitor(local) }
            }
        }
    }

    func ensureStarted() {
        guard !didStart else { return }
        didStart = true
        store.lastVolume = SystemControls.getOutputVolume() ?? 0.5
        startMonitoring()
    }

    func startMonitoring() {
        stopMonitoring()

        let status = MultitouchBridge.shared.start { [weak self] activeCount, avgX, avgY, hasActive in
            guard let self else { return }
            DispatchQueue.main.async {
                self.handleMultitouchFrame(activeCount: activeCount, avgX: avgX, avgY: avgY, hasActive: hasActive)
            }
        }
        store.multitouchStatus = status

        globalMonitor = NSEvent.addGlobalMonitorForEvents(matching: [.scrollWheel]) { [weak self] event in
            guard let self else { return }
            DispatchQueue.main.async {
                self.handleScrollEvent(event)
            }
        }

        localMonitor = NSEvent.addLocalMonitorForEvents(matching: [.scrollWheel]) { [weak self] event in
            guard let self else { return event }
            DispatchQueue.main.async {
                self.handleScrollEvent(event)
            }
            return event
        }
    }

    func stopMonitoring() {
        if let globalMonitor { NSEvent.removeMonitor(globalMonitor); self.globalMonitor = nil }
        if let localMonitor { NSEvent.removeMonitor(localMonitor); self.localMonitor = nil }
        MultitouchBridge.shared.stop()
    }

    func edge(forNormalizedX x: Double, y: Double) -> EdgeKind {
        if store.topEnabled && y >= store.topThreshold { return .top }
        if store.bottomEnabled && y <= store.bottomThreshold { return .bottom }
        if store.leftEnabled && x <= store.leftThreshold { return .left }
        if store.rightEnabled && x >= store.rightThreshold { return .right }
        return .none
    }

    private func handleMultitouchFrame(activeCount: Int, avgX: Double, avgY: Double, hasActive: Bool) {
        _ = avgX
        _ = avgY

        let now = CACurrentMediaTime()
        if now - lastUIUpdateTime >= 0.05 {
            lastUIUpdateTime = now
            store.activeTouchesCount = activeCount
        }

        guard store.isEnabled, store.useMultitouchY else { return }

        if store.ignoreWhenMouseDown && NSEvent.pressedMouseButtons != 0 {
            resetGestureState()
            return
        }

        let touches = MultitouchBridge.shared.snapshotTouches().filter { $0.active }
        guard hasActive, !touches.isEmpty else {
            resetGestureState()
            return
        }

        let touch: (id: Int32, x: Double, y: Double, active: Bool)
        if touches.count == 1 {
            touch = touches[0]
        } else if touches.count == 2, abs(touches[0].y - touches[1].y) < 0.08 {
            touch = (
                id: 0,
                x: (touches[0].x + touches[1].x) / 2.0,
                y: (touches[0].y + touches[1].y) / 2.0,
                active: true
            )
        } else {
            resetGestureState()
            return
        }

        if now - lastUIUpdateTime >= 0.05 {
            lastUIUpdateTime = now
            store.lastTouchX = touch.x
            store.lastTouchY = touch.y
        }

        if let prev = lastPosByID[touch.id] {
            let currentEdge = edge(forNormalizedX: touch.x, y: touch.y)
            let delta: Double
            switch currentEdge {
            case .top, .bottom:
                delta = touch.x - prev.x
            case .left, .right:
                delta = touch.y - prev.y
            case .none:
                delta = 0
            }
            accumulatedDelta += delta
            applyAccumulatedSteps(edge: currentEdge, requireEdgeHold: true)
        }
        lastPosByID[touch.id] = (x: touch.x, y: touch.y)
    }

    private func resetGestureState() {
        lastPosByID.removeAll()
        accumulatedDelta = 0
        lastActiveEdge = .none
        edgeEnterTime = 0
    }

    private func handleScrollEvent(_ event: NSEvent) {
        guard store.isEnabled, !store.useMultitouchY else { return }
        if store.ignoreWhenMouseDown && NSEvent.pressedMouseButtons != 0 {
            accumulatedDelta = 0
            return
        }
        let dx = event.scrollingDeltaX
        let dy = event.scrollingDeltaY
        guard abs(dx) > abs(dy) * 1.25 else { return }

        let y = approximateNormalizedCursorY()
        let currentEdge = edge(forNormalizedX: 0.5, y: y)
        accumulatedDelta += Double(dx) / 200.0
        applyAccumulatedSteps(edge: currentEdge, requireEdgeHold: false)
    }

    private func applyAccumulatedSteps(edge currentEdge: EdgeKind, requireEdgeHold: Bool) {
        let now = CACurrentMediaTime()

        if currentEdge != lastActiveEdge {
            accumulatedDelta = 0
            lastActiveEdge = currentEdge
            edgeEnterTime = now
            store.lastEdge = currentEdge
            return
        }

        store.lastEdge = currentEdge
        guard currentEdge != .none else { return }

        let action = store.action(for: currentEdge)
        guard action != .none else { return }

        if requireEdgeHold && (now - edgeEnterTime < store.edgeHoldDuration) {
            return
        }

        let threshold = max(0.02, store.sensitivity)
        guard abs(accumulatedDelta) >= threshold else { return }

        let sign: Float = accumulatedDelta > 0 ? 1 : -1
        accumulatedDelta = 0
        let step = sign * Float(store.stepAmount)
        let s = store.strings

        if action.isDiscrete {
            guard now - lastDiscreteFireTime >= 0.45 else { return }
            lastDiscreteFireTime = now
        }

        switch action {
        case .none:
            break
        case .volume:
            let res = SystemControls.adjustVolume(by: step)
            store.lastVolume = res.value
            let pct = Int(round(res.value * 100))
            store.statusMessage = s.statusText(.volume, percent: pct, fallback: !res.appliedToSystem)
            if store.hudEnabled {
                HUDController.shared.show(HUDPayload(
                    title: s.actionVolume,
                    subtitle: nil,
                    symbolName: res.value == 0 ? "speaker.slash.fill" : "speaker.wave.2.fill",
                    progress: Double(res.value),
                    accentColor: .orange
                ))
            }
        case .keyboardBacklight:
            let res = SystemControls.adjustKeyboardBrightness(by: step, fallbackCurrent: store.lastKeyboardBrightness)
            store.lastKeyboardBrightness = res.value
            let pct = Int(round(res.value * 100))
            store.statusMessage = s.statusText(.keyboardBacklight, percent: pct, fallback: !res.appliedToSystem)
            if store.hudEnabled {
                HUDController.shared.show(HUDPayload(
                    title: s.actionKeyboardBacklight,
                    subtitle: nil,
                    symbolName: "keyboard.fill",
                    progress: Double(res.value),
                    accentColor: .cyan
                ))
            }
        case .screenBrightness:
            let res = SystemControls.adjustScreenBrightness(by: step, fallbackCurrent: store.lastScreenBrightness)
            store.lastScreenBrightness = res.value
            let pct = Int(round(res.value * 100))
            store.statusMessage = s.statusText(.screenBrightness, percent: pct, fallback: !res.appliedToSystem)
            if store.hudEnabled {
                HUDController.shared.show(HUDPayload(
                    title: s.actionScreenBrightness,
                    subtitle: nil,
                    symbolName: "sun.max.fill",
                    progress: Double(res.value),
                    accentColor: .orange
                ))
            }
        case .muteToggle:
            let res = SystemControls.toggleMute(fallbackMuted: store.isMuted)
            store.isMuted = res.muted
            store.statusMessage = s.statusText(.muteToggle, percent: res.muted ? 0 : 100, fallback: !res.appliedToSystem)
            if store.hudEnabled {
                HUDController.shared.show(HUDPayload(
                    title: s.actionMuteToggle,
                    subtitle: res.muted ? s.mutedSubtitle : s.unmutedSubtitle,
                    symbolName: res.muted ? "speaker.slash.fill" : "speaker.fill",
                    progress: nil,
                    accentColor: .orange
                ))
            }
        case .playPause:
            SystemControls.sendMediaKey(NX_KEYTYPE_PLAY)
            store.statusMessage = s.statusText(.playPause)
            if store.hudEnabled {
                HUDController.shared.show(HUDPayload(title: s.actionPlayPause, subtitle: nil, symbolName: "playpause.fill", progress: nil, accentColor: .green))
            }
        case .nextTrack:
            SystemControls.sendMediaKey(NX_KEYTYPE_NEXT)
            store.statusMessage = s.statusText(.nextTrack)
            if store.hudEnabled {
                HUDController.shared.show(HUDPayload(title: s.actionNextTrack, subtitle: nil, symbolName: "forward.end.fill", progress: nil, accentColor: .green))
            }
        case .previousTrack:
            SystemControls.sendMediaKey(NX_KEYTYPE_PREVIOUS)
            store.statusMessage = s.statusText(.previousTrack)
            if store.hudEnabled {
                HUDController.shared.show(HUDPayload(title: s.actionPreviousTrack, subtitle: nil, symbolName: "backward.end.fill", progress: nil, accentColor: .green))
            }
        case .lockDisplay:
            SystemControls.sleepDisplay()
            store.statusMessage = s.statusText(.lockDisplay)
            if store.hudEnabled {
                HUDController.shared.show(HUDPayload(title: s.actionLockDisplay, subtitle: nil, symbolName: "moon.fill", progress: nil, accentColor: .purple))
            }
        }
    }

    private func approximateNormalizedCursorY() -> Double {
        guard let screen = NSScreen.main else { return 0.5 }
        let frame = screen.frame
        guard frame.height > 0 else { return 0.5 }
        let loc = NSEvent.mouseLocation
        return Double((loc.y - frame.minY) / frame.height).clamped(to: 0...1)
    }
}

private nonisolated extension Comparable {
    func clamped(to range: ClosedRange<Self>) -> Self {
        min(max(self, range.lowerBound), range.upperBound)
    }
}

// MARK: - Визуализатор трекпада и настройка граней

struct TrackpadZoneVisualizer: View {
    @ObservedObject var store: MacPadStore
    @State private var selectedEdge: EdgeKind = .top

    var body: some View {
        let s = store.strings

        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(s.zoneEditorTitle)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
                Spacer()
                Picker("", selection: $selectedEdge) {
                    Text(s.topEdge).tag(EdgeKind.top)
                    Text(s.bottomEdge).tag(EdgeKind.bottom)
                    Text(s.leftEdge).tag(EdgeKind.left)
                    Text(s.rightEdge).tag(EdgeKind.right)
                }
                .pickerStyle(.segmented)
                .frame(width: 215)
            }

            GeometryReader { geo in
                let w = geo.size.width
                let h = geo.size.height

                let topH = store.topEnabled ? max(16, h * (1.0 - store.topThreshold).clamped(to: 0.02...0.25)) : 0
                let botH = store.bottomEnabled ? max(16, h * store.bottomThreshold.clamped(to: 0.02...0.25)) : 0
                let leftW = store.leftEnabled ? max(18, w * store.leftThreshold.clamped(to: 0.02...0.25)) : 0
                let rightW = store.rightEnabled ? max(18, w * (1.0 - store.rightThreshold).clamped(to: 0.02...0.25)) : 0

                let touchX = (store.lastTouchX * w).clamped(to: 0...w)
                let touchY = ((1.0 - store.lastTouchY) * h).clamped(to: 0...h)

                ZStack(alignment: .topLeading) {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color(red: 0.11, green: 0.12, blue: 0.15),
                                    Color(red: 0.08, green: 0.09, blue: 0.11)
                                ],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .stroke(Color.white.opacity(0.10), lineWidth: 1)
                        )

                    if store.topEnabled {
                        Rectangle()
                            .fill(Color.orange.opacity(selectedEdge == .top ? 0.52 : 0.28))
                            .frame(width: w, height: topH)
                    }

                    if store.bottomEnabled {
                        Rectangle()
                            .fill(Color.cyan.opacity(selectedEdge == .bottom ? 0.52 : 0.28))
                            .frame(width: w, height: botH)
                            .offset(y: max(0, h - botH))
                    }

                    if store.leftEnabled {
                        Rectangle()
                            .fill(Color.purple.opacity(selectedEdge == .left ? 0.52 : 0.28))
                            .frame(width: leftW, height: h)
                    }

                    if store.rightEnabled {
                        Rectangle()
                            .fill(Color.green.opacity(selectedEdge == .right ? 0.52 : 0.28))
                            .frame(width: rightW, height: h)
                            .offset(x: max(0, w - rightW))
                    }

                    if store.activeTouchesCount > 0 {
                        HStack(spacing: 5) {
                            Circle()
                                .fill(.white)
                                .frame(width: 8, height: 8)
                            Text(String(format: "%.2f, %.2f", store.lastTouchX, store.lastTouchY))
                                .font(.system(size: 9, weight: .semibold, design: .monospaced))
                        }
                        .foregroundStyle(.white)
                        .padding(.horizontal, 7)
                        .padding(.vertical, 3)
                        .background(.black.opacity(0.75), in: Capsule())
                        .offset(
                            x: (touchX - 24).clamped(to: 4...max(4, w - 76)),
                            y: (touchY - 11).clamped(to: 4...max(4, h - 26))
                        )
                    }
                }
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
            .frame(height: 148)

            EdgeConfigRow(store: store, edge: selectedEdge)
        }
        .padding(12)
        .background(Color.primary.opacity(0.04), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}

private struct EdgeConfigRow: View {
    @ObservedObject var store: MacPadStore
    let edge: EdgeKind

    var body: some View {
        let s = store.strings

        VStack(spacing: 8) {
            HStack {
                Toggle(edgeTitle(s), isOn: enabledBinding)
                    .font(.caption.weight(.semibold))
                    .toggleStyle(.switch)
                    .tint(.orange)

                Spacer()

                Picker("", selection: actionBinding) {
                    ForEach(ZoneAction.allCases) { action in
                        Text(action.label(using: s)).tag(action)
                    }
                }
                .frame(width: 155)
                .disabled(!enabledBinding.wrappedValue)
            }

            MetricSliderRow(
                title: thresholdTitle(s),
                valueText: String(format: "%.2f", thresholdBinding.wrappedValue),
                tint: edgeTint,
                value: thresholdBinding,
                range: thresholdRange
            )
            .disabled(!enabledBinding.wrappedValue)
        }
    }

    private func edgeTitle(_ s: Strings) -> String {
        switch edge {
        case .top: return s.topEdge
        case .bottom: return s.bottomEdge
        case .left: return s.leftEdge
        case .right: return s.rightEdge
        case .none: return ""
        }
    }

    private func thresholdTitle(_ s: Strings) -> String {
        switch edge {
        case .top: return "\(s.topEdge) (y ≥)"
        case .bottom: return "\(s.bottomEdge) (y ≤)"
        case .left: return "\(s.leftEdge) (x ≤)"
        case .right: return "\(s.rightEdge) (x ≥)"
        case .none: return ""
        }
    }

    private var edgeTint: Color {
        switch edge {
        case .top: return .orange
        case .bottom: return .cyan
        case .left: return .purple
        case .right: return .green
        case .none: return .secondary
        }
    }

    private var thresholdRange: ClosedRange<Double> {
        switch edge {
        case .top, .right: return 0.75...0.99
        case .bottom, .left: return 0.01...0.25
        case .none: return 0...1
        }
    }

    private var enabledBinding: Binding<Bool> {
        switch edge {
        case .top: return $store.topEnabled
        case .bottom: return $store.bottomEnabled
        case .left: return $store.leftEnabled
        case .right: return $store.rightEnabled
        case .none: return .constant(false)
        }
    }

    private var actionBinding: Binding<ZoneAction> {
        Binding(
            get: { store.action(for: edge) },
            set: { newValue in
                switch edge {
                case .top: store.topAction = newValue
                case .bottom: store.bottomAction = newValue
                case .left: store.leftAction = newValue
                case .right: store.rightAction = newValue
                case .none: break
                }
            }
        )
    }

    private var thresholdBinding: Binding<Double> {
        switch edge {
        case .top: return $store.topThreshold
        case .bottom: return $store.bottomThreshold
        case .left: return $store.leftThreshold
        case .right: return $store.rightThreshold
        case .none: return .constant(0.5)
        }
    }
}

private struct MetricSliderRow: View {
    let title: String
    let valueText: String
    let tint: Color
    @Binding var value: Double
    let range: ClosedRange<Double>

    var body: some View {
        VStack(spacing: 3) {
            HStack {
                Text(title)
                    .font(.caption)
                    .foregroundStyle(.primary.opacity(0.85))
                Spacer()
                Text(valueText)
                    .font(.caption.monospacedDigit())
                    .foregroundStyle(.secondary)
            }
            Slider(value: $value, in: range)
                .tint(tint)
        }
    }
}

// MARK: - Главный поповер

struct MainPopoverView: View {
    @ObservedObject var store: MacPadStore
    @ObservedObject var engine: GestureEngine

    var body: some View {
        let s = store.strings

        VStack(spacing: 12) {
            HStack(spacing: 10) {
                Toggle(isOn: $store.isEnabled) {
                    Text(s.appActive)
                        .font(.system(size: 14, weight: .semibold))
                }
                .toggleStyle(.switch)
                .tint(.orange)

                Spacer()

                Picker("", selection: Binding(
                    get: { store.language },
                    set: { store.language = $0 }
                )) {
                    ForEach(AppLanguage.allCases) { lang in
                        Text(lang.displayName).tag(lang)
                    }
                }
                .pickerStyle(.segmented)
                .frame(width: 126)
            }

            HStack(spacing: 8) {
                Circle()
                    .fill(store.isEnabled ? Color.green : Color.secondary)
                    .frame(width: 7, height: 7)
                Text("\(s.trackpadStatusPrefix): \(store.multitouchStatus)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Spacer()
                Text(store.statusMessage.isEmpty ? s.readyStatus : store.statusMessage)
                    .font(.caption.weight(.medium))
                    .foregroundStyle(.primary.opacity(0.8))
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 7)
            .background(Color.primary.opacity(0.04), in: RoundedRectangle(cornerRadius: 10, style: .continuous))

            TrackpadZoneVisualizer(store: store)

            VStack(spacing: 8) {
                MetricSliderRow(
                    title: s.edgeHoldLabel,
                    valueText: "\(Int(store.edgeHoldDuration * 1000)) ms",
                    tint: .orange,
                    value: $store.edgeHoldDuration,
                    range: 0.0...0.40
                )
                MetricSliderRow(
                    title: s.sensitivityLabel,
                    valueText: String(format: "%.2f", store.sensitivity),
                    tint: .orange,
                    value: $store.sensitivity,
                    range: 0.03...0.35
                )
                MetricSliderRow(
                    title: s.stepLabel,
                    valueText: "\(Int(store.stepAmount * 100))%",
                    tint: .orange,
                    value: $store.stepAmount,
                    range: 0.01...0.20
                )
            }
            .padding(12)
            .background(Color.primary.opacity(0.04), in: RoundedRectangle(cornerRadius: 14, style: .continuous))

            HStack(spacing: 12) {
                Toggle(s.useMultitouch, isOn: $store.useMultitouchY)
                    .font(.caption)
                Spacer()
                Toggle(s.ignoreMouseDown, isOn: $store.ignoreWhenMouseDown)
                    .font(.caption)
            }
            .toggleStyle(.checkbox)

            HStack {
                Toggle(s.launchAtLogin, isOn: Binding(
                    get: { store.launchAtLoginEnabled },
                    set: { store.setLaunchAtLogin($0) }
                ))
                .font(.caption)
                .toggleStyle(.checkbox)

                Toggle(s.hudToggle, isOn: $store.hudEnabled)
                    .font(.caption)
                    .toggleStyle(.checkbox)

                Spacer()

                Button(s.restartTrackpad) {
                    engine.startMonitoring()
                }
                .buttonStyle(.bordered)
                .controlSize(.small)

                Button(s.quitApp) {
                    NSApplication.shared.terminate(nil)
                }
                .buttonStyle(.bordered)
                .controlSize(.small)
            }

            if let err = store.launchAtLoginError {
                Text(err)
                    .font(.caption2)
                    .foregroundStyle(.red)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .padding(14)
        .frame(width: 430)
        .environment(\.layoutDirection, store.language.layoutDirection)
        .onAppear {
            store.launchAtLoginEnabled = LaunchAtLogin.isEnabled
            engine.ensureStarted()
            if store.statusMessage == "Готово" {
                store.statusMessage = s.readyStatus
            }
        }
    }
}

@main
struct MacPadApp: App {
    @StateObject private var store: MacPadStore
    @StateObject private var engine: GestureEngine

    init() {
        NSApplication.shared.setActivationPolicy(.accessory)
        let s = MacPadStore()
        _store = StateObject(wrappedValue: s)
        _engine = StateObject(wrappedValue: GestureEngine(store: s))
    }

    var body: some Scene {
        MenuBarExtra {
            MainPopoverView(store: store, engine: engine)
        } label: {
            menuBarIcon()
        }
        .menuBarExtraStyle(.window)
    }

    @ViewBuilder
    private func menuBarIcon() -> some View {
        if let nsImage = loadMenuBarImage() {
            Image(nsImage: nsImage)
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: 16, height: 16)
        } else {
            Image(systemName: store.isEnabled ? "hand.point.up.left.fill" : "hand.point.up.left")
        }
    }

    private func loadMenuBarImage() -> NSImage? {
        if let assetImage = NSImage(named: "MacPadIcon") {
            assetImage.isTemplate = true
            return assetImage
        }
        if let url = Bundle.main.url(forResource: "MacPad", withExtension: "png"),
           let fileImage = NSImage(contentsOf: url) {
            fileImage.isTemplate = true
            return fileImage
        }
        return nil
    }
}
