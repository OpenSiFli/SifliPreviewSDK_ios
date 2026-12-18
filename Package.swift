// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "SifliPreviewSDK",
    platforms: [
        .iOS(.v15),
        .macOS(.v10_15)
    ],
    products: [
        .library(
            name: "SifliPreviewSDK",
            targets: ["SifliPreviewSDK"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/OpenSiFli/SifliOCore.git",
            .upToNextMajor(from: "2.2.7")
        ),
        .package(
            url: "https://github.com/OpenSiFli/SifliSol2Model_iOS.git",
            .upToNextMajor(from: "3.3.10")
        )
    ],
    targets: [
        .binaryTarget(
            name: "SifliPreviewSDK",
            path: "Sources/SifliPreviewSDK/SifliPreviewSDK.xcframework"
        )
    ]
)
