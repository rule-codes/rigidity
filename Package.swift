// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "rigidity",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Rigidity", targets: ["Rigidity"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/quantity", branch: "main"),
        .package(url: "https://github.com/rule-codes/modulus", branch: "main"),
        .package(url: "https://github.com/rule-codes/moment", branch: "main"),
    ],
    targets: [
        .target(
            name: "Rigidity",
            dependencies: [
                .product(name: "Quantity", package: "quantity"),
                .product(name: "Modulus", package: "modulus"),
                .product(name: "Moment", package: "moment"),
            ]
        ),
        .testTarget(
            name: "Rigidity Tests",
            dependencies: [
                .target(name: "Rigidity")
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
