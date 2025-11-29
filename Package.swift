// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SuperVPNKitAppExtension",
    platforms: [
        .iOS(.v15), .macOS(.v14)
    ],
    products: [
		.singleTargetLibrary("SuperVPNKitAppExtension"),
    ],
    dependencies: [
		.package(url: "https://github.com/ThanhHaiKhong/TunnelKit.git", branch: "master"),
    ],
    targets: [
        .target(
            name: "SuperVPNKitAppExtension",
            dependencies: [
                .product(name: "TunnelKitOpenVPNAppExtension", package: "TunnelKit")
            ]
        ),
        .testTarget(
            name: "SuperVPNKitAppExtensionTests",
            dependencies: [
				"SuperVPNKitAppExtension"
			]
		),
    ]
)

extension Product {
	static func singleTargetLibrary(_ name: String) -> Product {
		.library(name: name, targets: [name])
	}
}
