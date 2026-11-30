// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "maestra_ios",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(name: "maestra-ios", targets: ["maestra_ios"])
    ],
    dependencies: [
        .package(url: "https://github.com/maestra-io/ios-sdk", exact: "3.0.0"),
    ],
    targets: [
        .target(
            name: "maestra_ios",
            dependencies: [
                .product(name: "Maestra", package: "ios-sdk"),
            ]
        )
    ]
)
