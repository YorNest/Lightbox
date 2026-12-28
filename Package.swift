// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "Lightbox",
    platforms: [.iOS(.v11)],
    products: [
        .library(
            name: "Lightbox",
            targets: ["Lightbox"]),
    ],
    dependencies: [
      .package(url: "https://github.com/SDWebImage/SDWebImage.git", from: "5.1.0")
    ],
    targets: [
        .target(
            name: "Lightbox",
            dependencies: ["SDWebImage"],
            path: ".",
            exclude: [
              "iOSDemo", "Lightbox", "Images", "Lightbox.xcodeproj", "Lightbox.podspec",
              "Cartfile", "Cartfile.resolved", "circle.yml",
              "CONTRIBUTING.md", "LICENSE.md", "README.md"
            ],
            sources: ["Source"],
            resources: [.copy("Resources/Lightbox.bundle")]
            )
    ],
    swiftLanguageVersions: [.v5]
)
