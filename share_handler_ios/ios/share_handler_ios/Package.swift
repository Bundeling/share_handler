// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "share_handler_ios",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(name: "share-handler-ios", targets: ["share_handler_ios"]),
        // Models are exposed as their own product so host app share extension
        // targets can depend on them without pulling in Flutter.
        .library(name: "share-handler-ios-models", targets: ["share_handler_ios_models"])
    ],
    dependencies: [],
    targets: [
        .target(
            name: "share_handler_ios",
            dependencies: ["share_handler_ios_models"]
        ),
        // Sources/share_handler_ios_models is a symlink to ../Models/Sources/share_handler_ios_models,
        // which is where the share_handler_ios_models CocoaPods podspec expects the sources.
        .target(
            name: "share_handler_ios_models",
            dependencies: []
        )
    ]
)
