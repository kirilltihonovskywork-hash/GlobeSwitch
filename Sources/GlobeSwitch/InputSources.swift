import AppKit
import Carbon

struct InputSource: Identifiable, Hashable {
    let id: String
    let name: String
}

enum InputSources {
    private static func prop(_ s: TISInputSource, _ key: CFString) -> AnyObject? {
        TISGetInputSourceProperty(s, key).map { Unmanaged<AnyObject>.fromOpaque($0).takeUnretainedValue() }
    }

    private static func sources() -> [TISInputSource] {
        let filter = [kTISPropertyInputSourceCategory!: kTISCategoryKeyboardInputSource!,
                      kTISPropertyInputSourceIsSelectCapable!: true] as CFDictionary
        let types = [kTISTypeKeyboardLayout as String, kTISTypeKeyboardInputMode as String]
        let list = TISCreateInputSourceList(filter, false)?.takeRetainedValue() as? [TISInputSource] ?? []
        return list.filter { types.contains(prop($0, kTISPropertyInputSourceType) as? String ?? "") }
    }

    private static func source(_ id: String) -> TISInputSource? {
        sources().first { prop($0, kTISPropertyInputSourceID) as? String == id }
    }

    /// Input sources enabled in System Settings, in their menu order.
    static func enabled() -> [InputSource] {
        sources().compactMap { s in
            guard let id = prop(s, kTISPropertyInputSourceID) as? String else { return nil }
            // "ABC" is Apple's name for the plain Latin layout; people know it as English.
            let name = id == "com.apple.keylayout.ABC" ? "English" : prop(s, kTISPropertyLocalizedName) as? String ?? id
            return InputSource(id: id, name: name)
        }
    }

    static var currentID: String {
        prop(TISCopyCurrentKeyboardInputSource().takeRetainedValue(), kTISPropertyInputSourceID) as? String ?? ""
    }

    static func select(id: String) {
        if let s = source(id) { TISSelectInputSource(s) }
    }
}
