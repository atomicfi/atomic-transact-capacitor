// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "AtomicfiTransactCapacitor",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "AtomicfiTransactCapacitor",
            targets: ["TransactPluginPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor-swift-pm.git", from: "8.0.0")
    ],
    targets: [
        .target(
            name: "TransactPluginPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor-swift-pm"),
                .product(name: "Cordova", package: "capacitor-swift-pm"),
                "AtomicTransact",
                "MuppetIOS",
                "Uplink"
            ],
            path: "ios/Sources/TransactPluginPlugin"),
        .testTarget(
            name: "TransactPluginPluginTests",
            dependencies: ["TransactPluginPlugin"],
            path: "ios/Tests/TransactPluginPluginTests"),
        .binaryTarget(
            name: "AtomicTransact",
            url: "https://github.com/atomicfi/atomic-transact-ios/releases/download/3.39.0/AtomicTransact.xcframework.zip",
            checksum: "97dc31260c55c590d30208ce305ff51ba238301cd1eb909ebe05e539d40072ca"
        ),
        .binaryTarget(
            name: "MuppetIOS",
            url: "https://github.com/atomicfi/atomic-transact-ios/releases/download/3.39.0/MuppetIOS.xcframework.zip",
            checksum: "30c38a0748de1897096d8ab435b750fac710b2a9f4ced64c2c02198fd7096c59"
        ),
        .binaryTarget(
            name: "Uplink",
            url: "https://github.com/atomicfi/atomic-transact-ios/releases/download/3.39.0/Uplink.xcframework.zip",
            checksum: "15bfc0fdc95a6b7b7eea53fc8dc8704c3c369cc9e4b2f8f870d08640c0a2c246"
        ),
    ]
)
