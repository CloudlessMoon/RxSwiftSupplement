// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "RxSwiftSupplement",
    platforms: [
        .iOS(.v17),
        .macCatalyst(.v17)
    ],
    products: [
        .library(
            name: "RxSwiftSupplement",
            targets: ["RxSwiftSupplement"])
    ],
    dependencies: [
        .package(url: "https://github.com/CloudlessMoon/ThreadSafe", .upToNextMinor(from: "2.0.0")),
        .package(url: "https://github.com/ReactiveX/RxSwift", .upToNextMinor(from: "6.9.0"))
    ],
    targets: [
        .target(
            name: "RxSwiftSupplement",
            dependencies: [
                .product(name: "ThreadSafe", package: "ThreadSafe"),
                .product(name: "RxSwift", package: "RxSwift"),
                .product(name: "RxRelay", package: "RxSwift")
            ],
            path: "Sources")
    ],
    swiftLanguageVersions: [.v5]
)
