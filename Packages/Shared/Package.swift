// swift-tools-version:6.3

import PackageDescription

let package = Package(
    name: "Shared",
    platforms: [
        .iOS(.v18)
    ],
    products: [
        .library(name: "Shared", targets: ["Shared"])
    ],
    dependencies: [],
    targets: [
        .target(
            name: "Shared",
            dependencies: []
        )
    ]
)
