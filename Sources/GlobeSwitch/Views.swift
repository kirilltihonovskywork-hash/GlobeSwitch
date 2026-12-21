import AppKit
import ServiceManagement
import SwiftUI

// MARK: - Shared pieces

/// Pickers for the main pair and the double-tap language.
struct LanguagePickers: View {
    @AppStorage("primaryA") private var a = ""
    @AppStorage("primaryB") private var b = ""
    @AppStorage("third") private var third = ""
    private let sources = InputSources.enabled()

    var body: some View {
        Picker(L("First language"), selection: $a) { options }
        Picker(L("Second language"), selection: $b) { options }
        Picker(L("Double-tap"), selection: $third) {
            Text(L("Nothing")).tag("")
            Divider()
            options
        }
        Text(L("A tap switches between the first and second language, a quick double-tap selects the third."))
            .font(.callout).foregroundStyle(.secondary)
        if sources.count < 2 {
            Text(L("Add at least two input sources in System Settings → Keyboard → Text Input."))
                .font(.callout).foregroundStyle(.secondary)
        }
    }

    @ViewBuilder private var options: some View {
        ForEach(sources) { Text($0.name).tag($0.id) }
    }
}

struct GeneralToggles: View {
    @AppStorage("showHUD") private var showHUD = true
    @State private var atLogin = SMAppService.mainApp.status == .enabled

    var body: some View {
        Toggle(L("Show the switcher in the center of the screen"), isOn: $showHUD)
        Toggle(L("Open at login"), isOn: $atLogin)
            .onChange(of: atLogin) { _, on in
                try? on ? SMAppService.mainApp.register() : SMAppService.mainApp.unregister()
                atLogin = SMAppService.mainApp.status == .enabled
            }
    }
}

struct StatusLabel: View {
    let ok: Bool
    let okText: String
    let waitText: String

    var body: some View {
        Label(ok ? okText : waitText, systemImage: ok ? "checkmark.circle.fill" : "circle.dashed")
            .foregroundStyle(ok ? Color.green : Color.secondary)
            .font(.callout)
    }
}

private let tick = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

// MARK: - Settings

struct SettingsView: View {
    @State private var permission = KeyMonitor.hasPermission
    @State private var globeOff = Prefs.systemGlobeDisabled

    var body: some View {
        Form {
            Section(L("Languages")) { LanguagePickers() }
            Section(L("General")) { GeneralToggles() }
            Section(L("Setup")) {
                LabeledContent(L("Input Monitoring")) {
                    if permission { StatusLabel(ok: true, okText: L("Allowed"), waitText: "") }
                    else { Button(L("Open Settings")) { KeyMonitor.requestPermission(); NSWorkspace.shared.open(Prefs.inputMonitoringURL) } }
                }
                LabeledContent(L("Standard 🌐 action")) {
                    if globeOff { StatusLabel(ok: true, okText: L("Turned off"), waitText: "") }
                    else { Button(L("Open Settings")) { NSWorkspace.shared.open(Prefs.keyboardURL) } }
                }
            }
            Section {
                HStack {
                    Text("GlobeSwitch \(Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "")")
                    Spacer()
                    Link(L("Source code on GitHub"), destination: Prefs.repoURL)
                }
                .font(.callout).foregroundStyle(.secondary)
            }
        }
        .formStyle(.grouped)
        .frame(width: 460)
        .fixedSize()
        .onReceive(tick) { _ in
            permission = KeyMonitor.hasPermission
            globeOff = Prefs.systemGlobeDisabled
            if permission { (NSApp.delegate as? AppDelegate)?.startMonitor() }
        }
    }
}

// MARK: - Onboarding

struct OnboardingView: View {
    let finish: () -> Void
    @State private var step = 0
    @State private var permission = KeyMonitor.hasPermission
    @State private var globeOff = Prefs.systemGlobeDisabled
    private let steps = 4

    var body: some View {
        VStack(spacing: 0) {
            Group {
                switch step {
                case 0: welcome
                case 1: permissionStep
                case 2: globeStep
                default: languagesStep
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .padding(.horizontal, 40)
            .padding(.top, 36)

            HStack {
                if step > 0 { Button(L("Back")) { step -= 1 } }
                Spacer()
                HStack(spacing: 6) {
                    ForEach(0..<steps, id: \.self) { i in
                        Circle().fill(i == step ? Color.accentColor : Color.secondary.opacity(0.3)).frame(width: 6, height: 6)
                    }
                }
                Spacer()
                if step < steps - 1 {
                    Button(L("Continue")) { step += 1 }
                        .keyboardShortcut(.defaultAction)
                        .disabled(step == 1 && !permission)
                } else {
                    Button(L("Done")) { finish() }.keyboardShortcut(.defaultAction)
                }
            }
            .controlSize(.large)
            .padding(20)
        }
        .frame(width: 540, height: 520)
        .onReceive(tick) { _ in
            permission = KeyMonitor.hasPermission
            globeOff = Prefs.systemGlobeDisabled
            if permission { (NSApp.delegate as? AppDelegate)?.startMonitor() }
        }
    }

    private func header(_ symbol: String?, _ title: String, _ text: String) -> some View {
        VStack(spacing: 12) {
            if let symbol {
                Image(systemName: symbol).font(.system(size: 40, weight: .light)).foregroundStyle(Color.accentColor).frame(height: 64)
            } else {
                Image(nsImage: NSApp.applicationIconImage).resizable().frame(width: 84, height: 84)
            }
            Text(title).font(.title.weight(.semibold))
            Text(text).multilineTextAlignment(.center).foregroundStyle(.secondary).fixedSize(horizontal: false, vertical: true)
        }
        .padding(.bottom, 20)
    }

    private func row(_ symbol: String, _ title: String, _ text: String) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: symbol).font(.title2).foregroundStyle(Color.accentColor).frame(width: 30)
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.headline)
                Text(text).foregroundStyle(.secondary).fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
    }

    private var welcome: some View {
        VStack {
            header(nil, L("Welcome to GlobeSwitch"), L("Switch keyboard languages with the 🌐 key — instantly, every time."))
            VStack(spacing: 18) {
                row("bolt.fill", L("Instant"), L("The language changes the moment you release 🌐. No lag, no missed presses."))
                row("hand.tap.fill", L("Tap and double-tap"), L("A tap toggles your two main languages, a quick double-tap picks the third."))
                row("lock.fill", L("Private"), L("Works offline. Never records, stores or sends what you type. Open source."))
            }
        }
    }

    private var permissionStep: some View {
        VStack {
            header("keyboard.badge.eye", L("Allow Input Monitoring"),
                   L("macOS lets an app notice the 🌐 key only with this permission."))
            VStack(alignment: .leading, spacing: 10) {
                Label(L("Reacts only to pressing and releasing 🌐."), systemImage: "checkmark")
                Label(L("Other keys only tell a 🌐 tap from 🌐 shortcuts — they are never read or saved."), systemImage: "checkmark")
                Label(L("No internet access, no analytics. The code is open."), systemImage: "checkmark")
            }
            .font(.callout)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(14)
            .background(RoundedRectangle(cornerRadius: 10).fill(Color.secondary.opacity(0.08)))

            Spacer().frame(height: 22)
            if permission {
                StatusLabel(ok: true, okText: L("Permission granted"), waitText: "").font(.headline)
            } else {
                Text(L("Click the button, then turn on GlobeSwitch in the list."))
                    .font(.callout).foregroundStyle(.secondary)
                Button(L("Open System Settings")) {
                    KeyMonitor.requestPermission()
                    NSWorkspace.shared.open(Prefs.inputMonitoringURL)
                }
                .controlSize(.large).buttonStyle(.borderedProminent).padding(.top, 6)
                StatusLabel(ok: false, okText: "", waitText: L("Waiting for permission…")).padding(.top, 6)
            }
        }
    }

    private var globeStep: some View {
        VStack {
            header("globe", L("Turn off the standard 🌐 action"),
                   L("Otherwise macOS will also switch the language — late and sometimes twice."))
            Text(L("Keyboard → “Press 🌐 key to” → “Do Nothing”"))
                .font(.callout.weight(.medium))
                .padding(12)
                .background(RoundedRectangle(cornerRadius: 8).fill(Color.secondary.opacity(0.08)))
            Spacer().frame(height: 22)
            if globeOff {
                StatusLabel(ok: true, okText: L("Done — the standard action is off"), waitText: "").font(.headline)
            } else {
                Button(L("Open Keyboard Settings")) { NSWorkspace.shared.open(Prefs.keyboardURL) }
                    .controlSize(.large).buttonStyle(.borderedProminent)
            }
        }
    }

    private var languagesStep: some View {
        VStack {
            header("character.bubble", L("Choose your languages"), L("You can change this later in Settings."))
            Form {
                LanguagePickers()
                GeneralToggles()
            }
            .formStyle(.grouped)
            .scrollContentBackground(.hidden)
            .scrollDisabled(true)
        }
    }
}
