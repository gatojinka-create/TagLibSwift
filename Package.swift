// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "TagLibSwift",
    platforms: [
        .iOS(.v13),
        .macOS(.v10_15)
    ],
    products: [
        .library(name: "TagLibSwift", targets: ["TagLibSwift"]),
    ],
    dependencies: [],
    targets: [
        .binaryTarget(name: "TagLib", path: "TagLib.xcframework"),
        .target(
            name: "TagLibCBridge",
            dependencies: [
                .target(name: "TagLib")
            ],
            path: "Sources/TagLibCBridge",
            cxxSettings: [
                .headerSearchPath("."),
                .headerSearchPath("../../TagLib.xcframework/ios-arm64/Headers"),
                .headerSearchPath("../../TagLib.xcframework/ios-arm64/Headers/taglib/toolkit"),
                .headerSearchPath("../../TagLib.xcframework/ios-arm64/Headers/taglib")
            ],
            linkerSettings: [
                .linkedLibrary("c++"),
                .linkedLibrary("z")
            ]
        ),
        .target(
            name: "TagLibSwift",
            dependencies: [
                .target(name: "TagLibCBridge"),
                .target(name: "TagLib")
            ],
            path: "Sources/TagLibSwift"
        ),
        .testTarget(
            name: "TagLibSwiftTests",
            dependencies: ["TagLibSwift"],
            path: "Tests/TagLibSwiftTests",
            resources: [.process("Resources")]
        )
    ],
    cxxLanguageStandard: .cxx17
)
