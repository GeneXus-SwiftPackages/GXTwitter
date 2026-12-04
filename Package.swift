// swift-tools-version: 5.9
import PackageDescription

let package = Package(
	name: "GXTwitter",
	platforms: [.iOS("15.0")],
	products: [
		.library(
			name: "GXTwitter",
			targets: ["GXTwitterWrapper"])
	],
	dependencies: [
		.package(url: "https://github.com/GeneXus-SwiftPackages/GXCoreUI.git", exact: "5.1.0-beta.25"),
		.package(url: "https://github.com/GeneXus-SwiftPackages/GXTwitterKit", .upToNextMajor(from: "3.5.2"))
	],
	targets: [
		.target(name: "GXTwitterWrapper",
				dependencies: [
					"GXTwitter",
					.product(name: "GXCoreUI", package: "GXCoreUI", condition: .when(platforms: [.iOS])),
					.product(name: "GXTwitterKit", package: "GXTwitterKit", condition: .when(platforms: [.iOS]))
				],
				path: "Sources"),
		.binaryTarget(
			name: "GXTwitter",
			url: "https://pkgs.genexus.dev/iOS/beta/GXTwitter-5.1.0-beta.25.xcframework.zip",
			checksum: "e437633be9a57250c39a8654ff77f6896fd87e22b85ecc87ec9a927426c7af53"
		)
	]
)