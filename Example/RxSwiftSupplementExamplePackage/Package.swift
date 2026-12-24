// swift-tools-version:6.4
import PackageDescription

// 示例工程的壳包：把 Example 直接 import 的依赖收拢成一个静态产品，target 只链接它（做法同 rm-shared-kit/Example）。
// 外部依赖的版本沿用原 Podfile.lock 的。
let package = Package(
    name: "RxSwiftSupplementExamplePackage",
    platforms: [
        .iOS(.v17),
        .macCatalyst(.v17)
    ],
    products: [
        .library(name: "RxSwiftSupplementExampleDeps", type: .static, targets: ["Default", "Debug"])
    ],
    dependencies: [
        .package(path: "../.."),
        .package(url: "https://github.com/CloudlessMoon/ThreadSafe", .upToNextMajor(from: "3.0.00000")),
        .package(url: "https://github.com/ReactiveX/RxSwift", .upToNextMajor(from: "6.10.2")),
        .package(url: "https://github.com/SimplyDanny/SwiftLintPlugins", .upToNextMinor(from: "0.65.1"))
    ],
    targets: [
        .target(name: "Default", dependencies: [
            .product(name: "RxSwiftSupplement", package: "RxSwiftSupplement"),
            .product(name: "RxSwiftSupplementPropertyWrapper", package: "RxSwiftSupplement"),
            .product(name: "RxSwiftSupplementDisposeBag", package: "RxSwiftSupplement"),
            .product(name: "ThreadSafe", package: "ThreadSafe"),
            .product(name: "RxSwift", package: "RxSwift"),
            .product(name: "RxRelay", package: "RxSwift")
        ]),
        .target(
            name: "Debug",
            dependencies: [],
            plugins: [
                .plugin(name: "SwiftLintBuildToolPlugin", package: "SwiftLintPlugins")
            ]
        )
    ]
)
