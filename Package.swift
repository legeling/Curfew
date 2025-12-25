// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "Curfew",
    defaultLocalization: "en",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .executable(name: "Curfew", targets: ["Curfew"])
    ],
    targets: [
        .executableTarget(
            name: "Curfew",
            path: "Curfew",
            resources: [
                .process("Resources")
            ]
        )
    ]
)
