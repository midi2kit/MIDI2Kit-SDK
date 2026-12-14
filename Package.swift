// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "MIDI2Kit-SDK",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        // Individual modules for fine-grained dependency control
        .library(name: "MIDI2Core", targets: ["MIDI2Core"]),
        .library(name: "MIDI2Transport", targets: ["MIDI2Transport"]),
        .library(name: "MIDI2CI", targets: ["MIDI2CI"]),
        .library(name: "MIDI2PE", targets: ["MIDI2PE"]),

        // High-level API (use this for most applications)
        .library(name: "MIDI2Kit", targets: ["MIDI2Kit"])
    ],
    targets: [
        .binaryTarget(
            name: "MIDI2Core",
            url: "https://github.com/midi2kit/MIDI2Kit-SDK/releases/download/v1.0.20/MIDI2Core.xcframework.zip",
            checksum: "3e6ac7cbe299401f534c02ad5d14f4a01fcbda2a79d23cf53d6c59fa5661f171"
        ),
        .binaryTarget(
            name: "MIDI2Transport",
            url: "https://github.com/midi2kit/MIDI2Kit-SDK/releases/download/v1.0.20/MIDI2Transport.xcframework.zip",
            checksum: "aefcf053db771959a5512c6b61f2f6cca329486670cfb30fa1fcde4a0173b782"
        ),
        .binaryTarget(
            name: "MIDI2CI",
            url: "https://github.com/midi2kit/MIDI2Kit-SDK/releases/download/v1.0.20/MIDI2CI.xcframework.zip",
            checksum: "787be78881fccd5b1b60cc3f766111efb2dd798ab6de818a967c72b207e52873"
        ),
        .binaryTarget(
            name: "MIDI2PE",
            url: "https://github.com/midi2kit/MIDI2Kit-SDK/releases/download/v1.0.20/MIDI2PE.xcframework.zip",
            checksum: "92ab6896ee57d61de594573c3042a38a99aef8083a3fe10de0d84cae3a046d2e"
        ),
        .binaryTarget(
            name: "MIDI2Kit",
            url: "https://github.com/midi2kit/MIDI2Kit-SDK/releases/download/v1.0.20/MIDI2Kit.xcframework.zip",
            checksum: "f67e1350456ff686eaad9d7c33097d1e43659c4245ef907cab1c5f159073c3ba"
        )
    ]
)
