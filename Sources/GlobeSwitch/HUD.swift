import AppKit
import SwiftUI

/// The centered switcher, styled like the one macOS shows for Control-Space.
final class HUD {
    private var panel: NSPanel?
    private var hideWork: DispatchWorkItem?

    func show(ids: [String], selected: String) {
        let all = InputSources.enabled()
        let items = ids.compactMap { id in all.first { $0.id == id } }
        let panel = self.panel ?? makePanel()
        self.panel = panel
        let host = NSHostingView(rootView: HUDView(items: items, selected: selected))
        panel.contentView = host
        panel.setContentSize(host.fittingSize)
        if let f = (NSScreen.main ?? NSScreen.screens.first)?.frame {
            panel.setFrameOrigin(NSPoint(x: f.midX - panel.frame.width / 2, y: f.midY - panel.frame.height / 2))
        }
        panel.alphaValue = 1
        panel.orderFrontRegardless()

        hideWork?.cancel()
        let work = DispatchWorkItem { [weak panel] in
            NSAnimationContext.runAnimationGroup({ $0.duration = 0.2; panel?.animator().alphaValue = 0 },
                                                 completionHandler: { if panel?.alphaValue == 0 { panel?.orderOut(nil) } })
        }
        hideWork = work
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8, execute: work)
    }

    private func makePanel() -> NSPanel {
        let p = NSPanel(contentRect: .zero, styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
        p.isOpaque = false
        p.backgroundColor = .clear
        p.hasShadow = true
        p.ignoresMouseEvents = true
        p.level = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.overlayWindow)))
        p.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary, .ignoresCycle]
        return p
    }
}

struct HUDView: View {
    let items: [InputSource]
    let selected: String

    var body: some View {
        VStack(spacing: 4) {
            ForEach(items) { item in
                Text(item.name)
                    .font(.system(size: 17))
                    .foregroundStyle(Color.primary.opacity(0.7))
                    .lineLimit(1)
                    .frame(maxWidth: .infinity, minHeight: 56)
                    .background(RoundedRectangle(cornerRadius: 11, style: .continuous)
                        .fill(Color.primary.opacity(item.id == selected ? 0.12 : 0)))
            }
        }
        .padding(10)
        .frame(width: 250)
        .background(VisualEffect().clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous)))
    }
}

/// Native menu material (same as system menus and switchers), follows light/dark.
struct VisualEffect: NSViewRepresentable {
    func makeNSView(context: Context) -> NSVisualEffectView {
        let v = NSVisualEffectView()
        v.material = .menu
        v.blendingMode = .behindWindow
        v.state = .active
        return v
    }
    func updateNSView(_ v: NSVisualEffectView, context: Context) {}
}
