import AppKit
import SwiftUI

final class AppDelegate: NSObject, NSApplicationDelegate {
    private var statusItem: NSStatusItem!
    private let monitor = KeyMonitor()
    private var switcher = Switcher()
    private let hud = HUD()
    private var windows: [String: NSWindow] = [:]

    func applicationDidFinishLaunching(_ notification: Notification) {
        Prefs.registerDefaults()

        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        statusItem.button?.image = NSImage(systemSymbolName: "globe", accessibilityDescription: "GlobeSwitch")
        let menu = NSMenu()
        menu.addItem(item(L("Settings…"), #selector(openSettings), ","))
        menu.addItem(item(L("Welcome Guide"), #selector(openOnboarding)))
        menu.addItem(.separator())
        menu.addItem(NSMenuItem(title: L("Quit GlobeSwitch"), action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"))
        statusItem.menu = menu

        monitor.onTap = { [weak self] in self?.handleTap() }
        startMonitor()
        if !KeyMonitor.hasPermission || !Prefs.onboardingDone { openOnboarding() }
    }

    /// Reopening the app from Finder/Launchpad shows the settings.
    func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
        openSettings()
        return false
    }

    /// Only once permission exists: a tap created before that stays deaf.
    func startMonitor() {
        if KeyMonitor.hasPermission { monitor.start() }
    }

    private func handleTap() {
        let pair = Prefs.pair
        guard !pair.a.isEmpty, pair.a != pair.b else { return }
        let target = switcher.tap(current: InputSources.currentID, config: pair, at: ProcessInfo.processInfo.systemUptime)
        InputSources.select(id: target)
        if Prefs.showHUD { hud.show(ids: pair.ids, selected: target) }
    }

    private func item(_ title: String, _ action: Selector, _ key: String = "") -> NSMenuItem {
        let i = NSMenuItem(title: title, action: action, keyEquivalent: key)
        i.target = self
        return i
    }

    @objc func openSettings() {
        show("settings", title: L("GlobeSwitch Settings"), SettingsView())
    }

    @objc func openOnboarding() {
        show("onboarding", title: "", OnboardingView { [weak self] in
            Prefs.onboardingDone = true
            self?.windows["onboarding"]?.close()
        })
    }

    private func show<V: View>(_ key: String, title: String, _ view: V) {
        let window = windows[key] ?? {
            let w = NSWindow(contentViewController: NSHostingController(rootView: view))
            w.styleMask = [.titled, .closable, .fullSizeContentView]
            w.title = title
            w.titlebarAppearsTransparent = title.isEmpty
            w.isReleasedWhenClosed = false
            w.center()
            windows[key] = w
            return w
        }()
        NSApp.activate()
        window.makeKeyAndOrderFront(nil)
    }
}
