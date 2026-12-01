// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorLiveActivities",
    platforms: [.iOS("16.1")],
    products: [
        .library(
            name: "CapgoCapacitorLiveActivities",
            targets: ["CapgoLiveActivitiesPlugin"]),
        .library(
            name: "CapgoLiveActivitiesShared",
            targets: ["CapgoLiveActivitiesShared"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapgoLiveActivitiesShared",
            path: "ios/Sources/CapgoLiveActivitiesShared"),
        .target(
            name: "CapgoLiveActivitiesPlugin",
            dependencies: [
                "CapgoLiveActivitiesShared",
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapgoLiveActivitiesPlugin"),
        .testTarget(
            name: "CapgoLiveActivitiesPluginTests",
            dependencies: ["CapgoLiveActivitiesPlugin"],
            path: "ios/Tests/CapgoLiveActivitiesPluginTests"),
        .testTarget(
            name: "CapgoLiveActivitiesSharedTests",
            dependencies: ["CapgoLiveActivitiesShared"],
            path: "ios/Tests/CapgoLiveActivitiesSharedTests")
    ]
)
