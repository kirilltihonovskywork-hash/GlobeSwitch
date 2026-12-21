import AppKit

if CommandLine.arguments.contains("--selftest") {
    Switcher.selfTest()
    print("selftest ok")
    exit(0)
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()
