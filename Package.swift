// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "GlobeSwitch",
    platforms: [.macOS(.v14)],
    targets: [.executableTarget(name: "GlobeSwitch", path: "Sources/GlobeSwitch")]
)
