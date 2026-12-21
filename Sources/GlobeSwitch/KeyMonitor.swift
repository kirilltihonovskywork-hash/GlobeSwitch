import CoreGraphics
import Foundation

/// Listens (read-only) for a lone tap of the 🌐/fn key.
/// Other keys only mark "fn was used as a modifier"; their codes are never read or stored.
final class KeyMonitor {
    var onTap: () -> Void = {}
    private var tap: CFMachPort?
    private var fnDown = false, otherKey = false
    private var downAt: TimeInterval = 0

    static var hasPermission: Bool { CGPreflightListenEventAccess() }
    /// Adds the app to Input Monitoring in System Settings (switched off) and shows the system prompt.
    static func requestPermission() { _ = CGRequestListenEventAccess() }

    func start() {
        guard tap == nil else { return }
        let mask = CGEventMask((1 << CGEventType.flagsChanged.rawValue) | (1 << CGEventType.keyDown.rawValue))
        tap = CGEvent.tapCreate(
            tap: .cgSessionEventTap, place: .headInsertEventTap, options: .listenOnly,
            eventsOfInterest: mask,
            callback: { _, type, event, info in
                Unmanaged<KeyMonitor>.fromOpaque(info!).takeUnretainedValue().handle(type, event)
                return Unmanaged.passUnretained(event)
            },
            userInfo: Unmanaged.passUnretained(self).toOpaque())
        guard let tap else { return }
        CFRunLoopAddSource(CFRunLoopGetMain(), CFMachPortCreateRunLoopSource(nil, tap, 0), .commonModes)
        CGEvent.tapEnable(tap: tap, enable: true)
    }

    private func handle(_ type: CGEventType, _ event: CGEvent) {
        switch type {
        case .tapDisabledByTimeout, .tapDisabledByUserInput:
            if let tap { CGEvent.tapEnable(tap: tap, enable: true) }
        case .keyDown:
            otherKey = true // fn+arrow, fn+F-key… is a shortcut, not a tap
        case .flagsChanged:
            let fn = event.flags.contains(.maskSecondaryFn)
            let now = ProcessInfo.processInfo.systemUptime
            if fn && !fnDown {
                fnDown = true; otherKey = false; downAt = now
            } else if !fn && fnDown {
                fnDown = false
                if !otherKey && now - downAt < 0.6 { onTap() } // a long hold is not a tap
            } else if fnDown {
                otherKey = true // another modifier joined fn
            }
        default: break
        }
    }
}
