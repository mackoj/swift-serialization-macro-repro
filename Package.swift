// swift-tools-version: 6.4
import PackageDescription

let cases = ["Control", "ConditionalAttributes", "CustomInitializer"]

let package = Package(
    name: "swift-serialization-macro-repro",
    platforms: [.macOS("27")],
    dependencies: [
        .package(url: "https://github.com/swiftlang/swift-serialization.git", exact: "0.1.2")
    ],
    targets: cases.map { name in
        .target(
            name: name,
            dependencies: [.product(name: "Serialization", package: "swift-serialization")],
            swiftSettings: [.define("SERIALIZATION")]
        )
    }
)
