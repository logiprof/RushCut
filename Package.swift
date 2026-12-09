// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "RushCut",
    platforms: [.macOS(.v15)],
    targets: [
        .executableTarget(
            name: "RushCut",
            path: "Sources/RushCut",
            linkerSettings: [
                // FoundationModels (Apple Intelligence) n'existe qu'à partir de macOS 26 : liaison faible
                // pour que l'application démarre aussi sous macOS 15 Sequoia.
                .unsafeFlags(["-Xlinker", "-weak_framework", "-Xlinker", "FoundationModels"]),
            ]
        ),
        .testTarget(
            name: "RushCutTests",
            dependencies: ["RushCut"],
            path: "Tests/RushCutTests"
        ),
    ],
    swiftLanguageModes: [.v5]
)
