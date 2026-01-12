// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "Foo",
    platforms: [.macOS(.v26)],
    targets: [
        .executableTarget(
            name: "Foo"
        ),
        .plugin(
            name: "BuildPlugin",
            capability: .command(intent: .custom(verb: "build", description: ""))
        )
    ]
)
