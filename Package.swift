// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "UnzipDict",
    platforms: [.macOS("26.0")],
    targets: [
        .executableTarget(
            name: "UnzipDict",
            path: "Sources",
            resources: [.process("Resources")],
            swiftSettings: [.unsafeFlags(["-parse-as-library"])]
        ),
        .testTarget(name: "UnzipDictTests", dependencies: ["UnzipDict"], path: "Tests")
    ]
)
