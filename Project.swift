import ProjectDescription

let project = Project(
    name: "XerlabsWebOS",
    targets: [
        Target(
            name: "XerlabsWebOS",
            platform: .iOS,
            product: .app,
            bundleId: "com.xerlabs.webos",
            deploymentTarget: .iOS(targetVersion: "13.0", devices: .ipad),
            infoPlist: .extendingDefault(with: [
                "NSCameraUsageDescription": "This app requires camera access to take photos.",
                "NSMicrophoneUsageDescription": "This app requires microphone access for recording sound.",
                "NSLocationWhenInUseUsageDescription": "This app requires location access to provide local services.",
                "NSPhotoLibraryUsageDescription": "This app requires storage access to save and upload photos.",
                "NSAppTransportSecurity": [
                    "NSAllowsArbitraryLoads": true
                ]
            ]),
            sources: ["LeanIOS/**"],
            dependencies: []
        )
    ]
)