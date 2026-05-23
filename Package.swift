// swift-tools-version: 6.3
import PackageDescription

let swiftSettings: [SwiftSetting] = [
    .enableUpcomingFeature("StrictConcurrency"),
    .swiftLanguageMode(.v6),
]

let package = Package(
    name: "AIUICollection",
    platforms: [
        .iOS("26.5"),
        .macOS("26.5"),
        .visionOS("26.5"),
    ],
    products: [
        .library(name: "AIUICollection", targets: ["AIUICollection"]),
    ],
    dependencies: [
        .package(url: "https://github.com/PangJiaxin0326/AIToolKit.git", branch: "main"),
    ],
    targets: [
        .target(
            name: "AIUICollection",
            dependencies: [
                .product(name: "AIToolKit", package: "AIToolKit"),
            ],
            swiftSettings: swiftSettings
        ),
    ]
)
