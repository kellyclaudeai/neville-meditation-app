// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "NevilleMeditation",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        .library(
            name: "NevilleMeditation",
            targets: ["NevilleMeditation"]),
    ],
    targets: [
        .target(
            name: "NevilleMeditation",
            path: "NevilleMeditation",
            resources: [
                .process("Resources")
            ]
        )
    ]
)
