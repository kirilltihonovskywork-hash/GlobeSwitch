// Renders Resources/AppIcon.icns and AppIcon.png from the SVGs: run `swift scripts/make-icon.swift` from the repo root.
// AppIcon-small.svg has heavier lines and is used up to 32 px. WebKit does the drawing: AppKit's SVG support skips blurs.
import AppKit
import WebKit

@MainActor func render(_ px: Int) async throws -> Data {
    let svg = try String(contentsOfFile: "Resources/AppIcon\(px <= 32 ? "-small" : "").svg", encoding: .utf8)
    let web = WKWebView(frame: NSRect(x: 0, y: 0, width: 1024, height: 1024))
    web.setValue(false, forKey: "drawsBackground")
    web.loadHTMLString("<body style='margin:0'>\(svg)", baseURL: nil)
    repeat { try await Task.sleep(for: .milliseconds(100)) } while web.isLoading
    let shot = try await web.takeSnapshot(configuration: nil)
    let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: px, pixelsHigh: px, bitsPerSample: 8,
                               samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB,
                               bytesPerRow: 0, bitsPerPixel: 0)!
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
    NSGraphicsContext.current!.imageInterpolation = .high
    shot.draw(in: NSRect(x: 0, y: 0, width: px, height: px))
    return rep.representation(using: .png, properties: [:])!
}

_ = NSApplication.shared
let iconset = FileManager.default.temporaryDirectory.appendingPathComponent("AppIcon.iconset")
try? FileManager.default.removeItem(at: iconset)
try FileManager.default.createDirectory(at: iconset, withIntermediateDirectories: true)
for base in [16, 32, 128, 256, 512] {
    try await render(base).write(to: iconset.appendingPathComponent("icon_\(base)x\(base).png"))
    try await render(base * 2).write(to: iconset.appendingPathComponent("icon_\(base)x\(base)@2x.png"))
}
try await render(1024).write(to: URL(fileURLWithPath: "Resources/AppIcon.png"))
let p = try Process.run(URL(fileURLWithPath: "/usr/bin/iconutil"),
                        arguments: ["-c", "icns", iconset.path, "-o", "Resources/AppIcon.icns"])
p.waitUntilExit()
print(p.terminationStatus == 0 ? "Resources/AppIcon.icns" : "iconutil failed")
