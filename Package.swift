// swift-tools-version:5.7

import PackageDescription

let package = Package(
    name: "BigoADSMediation",
    platforms: [
        .iOS(.v13),
    ],
    products: [
        .library(name: "BigoADSAdMobAdapter", targets: ["BigoADSAdMobAdapter"]),
        .library(name: "BigoADSIronSourceAdapter", targets: ["BigoADSIronSourceAdapter"]),
        .library(name: "BigoADSMaxAdapter", targets: ["BigoADSMaxAdapter"]),
        .library(name: "BigoADSNewMaxAdapter", targets: ["BigoADSNewMaxAdapter"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/bigo-ads/BigoADS-Swift-Package.git",
            exact: "6.3.0"
        ),
    ],
    targets: [
        .target(
            name: "BigoADSAdMobAdapter",
            dependencies: [
                "bigo_ads_admob_adapter",
                .product(name: "BigoADS", package: "bigoads-swift-package"),
            ]
        ),
        .target(
            name: "BigoADSIronSourceAdapter",
            dependencies: [
                "bigo_ads_ironsource_adapter",
                .product(name: "BigoADS", package: "bigoads-swift-package"),
            ]
        ),
        .target(
            name: "BigoADSMaxAdapter",
            dependencies: [
                "bigo_ads_max_adapter",
                .product(name: "BigoADS", package: "bigoads-swift-package"),
            ]
        ),
        .target(
            name: "BigoADSNewMaxAdapter",
            dependencies: [
                "bigo_ads_new_max_adapter",
                .product(name: "BigoADS", package: "bigoads-swift-package"),
            ]
        ),
        .binaryTarget(
            name: "bigo_ads_admob_adapter",
            url: "https://static-fed-oss.adsbigo.com/bigoads-framework/bigo_ads_admob_adapter_6.3.0.0_55.zip",
            checksum: "27397e7124f8caffbf845cccd04c71dee48fc6b02ccaa5b480d28da9e02eb6f8"
        ),
        .binaryTarget(
            name: "bigo_ads_ironsource_adapter",
            url: "https://static-fed-oss.adsbigo.com/bigoads-framework/bigo-ads-ironsource-adapter_6.3.0.0_55.zip",
            checksum: "89f2540cd3a24d1b3044919d5a0a389c68b42f82c545ffedbdffeeb957e96005"
        ),
        .binaryTarget(
            name: "bigo_ads_max_adapter",
            url: "https://static-fed-oss.adsbigo.com/bigoads-framework/bigo_ads_max_adapter_6.3.0.0_55.zip",
            checksum: "c5133c9a56eebd22197ac04adc829e63dc9586d3a350af5261de1bc798f066e5"
        ),
        .binaryTarget(
            name: "bigo_ads_new_max_adapter",
            url: "https://static-fed-oss.adsbigo.com/bigoads-framework/bigo_ads_new_max_adapter_6.3.0.0_55.zip",
            checksum: "98ad9e823eb05543b56b911245d6818c407f445be211eb051adebaad8997bae5"
        ),
    ]
)
