import Foundation

struct Pair {
    var a: String
    var b: String
    var third: String?
    var ids: [String] { [a, b] + (third.map { [$0] } ?? []) }
}

/// Decides which input source a 🌐 tap selects.
/// A tap toggles the main pair right away (no waiting); a second tap within
/// `doubleTapWindow` turns that into "go to the third language".
struct Switcher {
    static let doubleTapWindow: TimeInterval = 0.35
    private var lastTap: TimeInterval = -.infinity
    private var beforeTap: String?   // source that was active before the last single tap
    private var returnTo: String?    // pair language to come back to from the third one

    mutating func tap(current: String, config c: Pair, at t: TimeInterval) -> String {
        defer { lastTap = t }
        if let third = c.third, t - lastTap < Self.doubleTapWindow,
           let before = beforeTap, before == c.a || before == c.b {
            beforeTap = nil
            returnTo = before
            return third
        }
        beforeTap = current
        if current == c.a { return c.b }
        if current == c.b { return c.a }
        return returnTo == c.b ? c.b : c.a
    }

    static func selfTest() {
        let c = Pair(a: "UA", b: "EN", third: "RU")
        var s = Switcher()
        precondition(s.tap(current: "UA", config: c, at: 0) == "EN")
        precondition(s.tap(current: "EN", config: c, at: 1) == "UA", "slow taps toggle the pair")
        precondition(s.tap(current: "UA", config: c, at: 2) == "EN")
        precondition(s.tap(current: "EN", config: c, at: 2.2) == "RU", "double tap goes to the third")
        precondition(s.tap(current: "RU", config: c, at: 3) == "UA", "from the third, back to where you were")
        precondition(s.tap(current: "UA", config: c, at: 3.1) == "EN", "tap after leaving the third is not a double tap")
        precondition(s.tap(current: "RU", config: c, at: 9) == "UA", "unknown history falls back to the first")
        var n = Switcher()
        let two = Pair(a: "UA", b: "EN", third: nil)
        precondition(n.tap(current: "UA", config: two, at: 0) == "EN")
        precondition(n.tap(current: "EN", config: two, at: 0.1) == "UA", "no third: quick taps just toggle")
    }
}
