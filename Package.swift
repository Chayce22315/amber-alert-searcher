// swift-tools-version: 5.9
// Open in Xcode 15+ on macOS → select the iOS run destination → Run.
import PackageDescription

let package = Package(
    name: "AmberAlertSearcher",
    platforms: [.iOS(.v17)],
    products: [
        .executable(name: "AmberAlertSearcher", targets: ["AmberAlertSearcher"]),
    ],
    targets: [
        .executableTarget(
            name: "AmberAlertSearcher",
            path: "Sources/AmberAlertSearcher"
        ),
    ]
)
