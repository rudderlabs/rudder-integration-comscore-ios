// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "Rudder-Comscore",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(
            name: "Rudder-Comscore",
            targets: ["Rudder-Comscore"]),
    ],
    dependencies: [
        .package(name: "ComScore", url: "https://github.com/comScore/Comscore-Swift-Package-Manager", .upToNextMajor(from: "6.13.0")),
        .package(name: "Rudder", url: "https://github.com/rudderlabs/rudder-sdk-ios", .upToNextMajor(from: "1.23.0")),
    ],

    targets: [
        .target(
            name: "Rudder-Comscore",
            dependencies: [
                .product(name: "ComScore", package: "ComScore"),
                .product(name: "Rudder", package: "Rudder"),
            ],
            path: "Rudder-Comscore",
            sources: ["Classes/"],
            publicHeadersPath: "Classes/",
            cSettings: [
                .headerSearchPath("Classes/")
            ]
        ),
    ]
)
