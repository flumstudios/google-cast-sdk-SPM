// swift-tools-version:6.1
import PackageDescription

struct PackageMetadata {
    static let version: String = "4.8.3"
    static let checksum: String = "b53cc17671154f5ff4ba99165a8b9a6d677e8165715830b91cc1857634b33901"
}

let package = Package(
    name: "GoogleCast",
    platforms: [
        .iOS(.v14),
    ],
    products: [
        .library(
            name: "GoogleCast",
            targets: ["GoogleCast"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "GoogleCast",
            url: "https://github.com/flumstudios/GoogleChromeCastSPM/releases/download/\(PackageMetadata.version)/GoogleCast.xcframework.zip",
            checksum: PackageMetadata.checksum
        )
    ]
)
