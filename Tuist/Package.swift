// swift-tools-version: 5.9
import PackageDescription

let package = Package(
  name: "PackageName",
  dependencies: [
    .package(url: "https://github.com/Alamofire/Alamofire.git", from: "5.6.0"),
    .package(url: "https://github.com/ReactiveX/RxSwift.git", from: "6.0.0"),
    .package(url: "https://github.com/onevcat/Kingfisher.git", from: "7.0.0"),
    .package(url: "https://github.com/SnapKit/SnapKit.git", from: "5.0.0"),
    .package(url: "https://github.com/Moya/Moya.git", from: "15.0.0"),
    .package(url: "https://github.com/SwiftyJSON/SwiftyJSON.git", from: "5.0.0"),
    .package(url: "https://github.com/mxcl/PromiseKit.git", from: "6.13.0"),
    .package(url: "https://github.com/airbnb/lottie-spm.git", from: "4.0.0"),
    .package(url: "https://github.com/pointfreeco/swift-snapshot-testing.git", from: "1.9.0"),
//    .package(url: "https://github.com/danielgindi/Charts.git", from: "5.0.0"),
    .package(url: "https://github.com/devxoul/Then.git", from: "2.0.0"),
    .package(url: "https://github.com/Juanpe/SkeletonView.git", from: "1.31.0"),
    .package(url: "https://github.com/Instagram/IGListKit.git", from: "4.0.0"),
    .package(url: "https://github.com/Swinject/Swinject.git", from: "2.8.0"),
    .package(url: "https://github.com/ra1028/DifferenceKit.git", from: "1.0.0")
  ]
)
