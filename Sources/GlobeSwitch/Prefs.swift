import Foundation

func L(_ s: String) -> String { NSLocalizedString(s, comment: "") }

enum Prefs {
    static let defaults = UserDefaults.standard

    static func registerDefaults() {
        defaults.register(defaults: ["showHUD": true])
        guard defaults.string(forKey: "primaryA") == nil else { return }
        let ids = InputSources.enabled().map(\.id)
        defaults.set(ids.first ?? "", forKey: "primaryA")
        defaults.set(ids.dropFirst().first ?? "", forKey: "primaryB")
        defaults.set(ids.dropFirst(2).first ?? "", forKey: "third")
    }

    static var showHUD: Bool { defaults.bool(forKey: "showHUD") }

    static var onboardingDone: Bool {
        get { defaults.bool(forKey: "onboardingDone") }
        set { defaults.set(newValue, forKey: "onboardingDone") }
    }

    /// Saved choice, repaired if a language was removed from System Settings meanwhile.
    static var pair: Pair {
        let all = InputSources.enabled().map(\.id)
        var a = defaults.string(forKey: "primaryA") ?? ""
        if !all.contains(a) { a = all.first ?? "" }
        var b = defaults.string(forKey: "primaryB") ?? ""
        if !all.contains(b) || b == a { b = all.first { $0 != a } ?? a }
        let t = defaults.string(forKey: "third").flatMap { all.contains($0) && $0 != a && $0 != b ? $0 : nil }
        return Pair(a: a, b: b, third: t)
    }

    /// 0 = "Press 🌐 key to: Do Nothing".
    static var systemGlobeDisabled: Bool {
        let domain = "com.apple.HIToolbox" as CFString
        CFPreferencesAppSynchronize(domain)
        return (CFPreferencesCopyAppValue("AppleFnUsageType" as CFString, domain) as? Int) == 0
    }

    static let inputMonitoringURL = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_ListenEvent")!
    static let keyboardURL = URL(string: "x-apple.systempreferences:com.apple.Keyboard-Settings.extension")!
    static let repoURL = URL(string: "https://github.com/kirilltihonovskywork-hash/GlobeSwitch")!
}
