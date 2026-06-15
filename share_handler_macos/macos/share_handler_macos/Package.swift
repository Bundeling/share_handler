// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "share_handler_macos",
    platforms: [
        .macOS("10.15")
    ],
    products: [
        .library(name: "share-handler-macos", targets: ["share_handler_macos"])
    ],
    dependencies: [],
    targets: [
        .target(
            name: "share_handler_macos",
            dependencies: []
        )
    ]
)
