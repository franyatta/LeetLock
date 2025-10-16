// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "LeetLock",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "LeetLock",
            targets: ["LeetLock"]),
    ],
    targets: [
        .target(
            name: "LeetLock",
            dependencies: []),
    ]
)
