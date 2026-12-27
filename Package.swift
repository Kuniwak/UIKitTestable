// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "UIKitTestable",
    platforms: [
        .iOS(.v15),
    ],
    products: [
        .library(name: "UIKitTestable", targets: ["UIKitTestable"]),
        .library(name: "UIKitAssertions", targets: ["UIKitAssertions"]),
    ],
    targets: [
        .target(
            name: "UIKitTestable",
            path: "UIKitTestable/UIKitTestable",
            exclude: ["DebugTests.swift", "Info.plist", "UIKitTestable.h"]
        ),
        .target(
            name: "UIKitAssertions",
            dependencies: ["UIKitTestable"],
            path: "UIKitAssertions/UIKitAssertions",
            exclude: ["Info.plist", "UIKitAssertions.h"]
        ),
    ]
)
