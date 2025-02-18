// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "NeoShadow",
  platforms: [.iOS(.v17), .macOS(.v14)],
  products: [
    .library(
      name: "NeoShadow",
      targets: ["NeoShadow"]
    )
  ],
  targets: [
    .target(
      name: "NeoShadow",
      resources: [.process("Shaders")]
    )
  ]
)
