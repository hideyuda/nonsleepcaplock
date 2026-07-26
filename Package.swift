// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "NonSleepCapLock",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .executable(name: "NonSleepCapLock", targets: ["NonSleepCapLock"]),
        .executable(name: "nonsleepcaplock-pmset", targets: ["NonSleepCapLockPmsetHelper"])
    ],
    targets: [
        .executableTarget(
            name: "NonSleepCapLock"
        ),
        .executableTarget(
            name: "NonSleepCapLockPmsetHelper"
        ),
        .testTarget(
            name: "NonSleepCapLockTests",
            dependencies: ["NonSleepCapLock"]
        )
    ],
    swiftLanguageModes: [.v5]
)
