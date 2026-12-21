// swift-tools-version:6.4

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
            targets: ["RxSwiftSupplement"]
        ),
        .library(
            name: "RxSwiftSupplementCore",
            targets: ["RxSwiftSupplementCore"]
        ),
        .library(
            name: "RxSwiftSupplementPropertyWrapper",
            targets: ["RxSwiftSupplementCore", "RxSwiftSupplementPropertyWrapper"]
        ),
        .library(
            name: "RxSwiftSupplementDisposeBag",
            targets: ["RxSwiftSupplementCore", "RxSwiftSupplementDisposeBag"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/CloudlessMoon/ThreadSafe", .upToNextMajor(from: "3.0.0")),
        .package(url: "https://github.com/ReactiveX/RxSwift", .upToNextMajor(from: "6.10.2"))
    ],
    targets: [
        .target(
            name: "RxSwiftSupplement",
            dependencies: [
                .target(name: "RxSwiftSupplementCore"),
                .target(name: "RxSwiftSupplementPropertyWrapper"),
                .target(name: "RxSwiftSupplementDisposeBag")
            ],
            path: "Sources/RxSwiftSupplement"
        ),
        .target(
            name: "RxSwiftSupplementCore",
            dependencies: [],
            path: "Sources/Core"
        ),
        .target(
            name: "RxSwiftSupplementPropertyWrapper",
            dependencies: [
                .target(name: "RxSwiftSupplementCore"),
                .product(name: "RxSwift", package: "RxSwift"),
                .product(name: "RxRelay", package: "RxSwift")
            ],
            path: "Sources/PropertyWrapper"
        ),
        .target(
            name: "RxSwiftSupplementDisposeBag",
            dependencies: [
                .target(name: "RxSwiftSupplementCore"),
                .product(name: "RxSwift", package: "RxSwift"),
                .product(name: "ThreadSafe", package: "ThreadSafe")
            ],
            path: "Sources/DisposeBag"
        ),
    ],
    swiftLanguageModes: [.v5]
)
