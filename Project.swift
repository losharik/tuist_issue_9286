import ProjectDescription

// Mapping of modules to their external dependencies
let moduleDependencies: [Int: [String]] = [
    1: ["Alamofire"], 2: ["Alamofire"],
    3: ["RxSwift"], 4: ["RxSwift"],
    5: ["Kingfisher"], 6: ["Kingfisher"],
    7: ["SnapKit"], 8: ["SnapKit"],
    9: ["Moya"], 10: ["Moya"],
    11: ["SwiftyJSON"], 12: ["SwiftyJSON"],
    13: ["PromiseKit"], 14: ["PromiseKit"],
    15: ["Lottie"], 16: ["Lottie"],
    17: ["SnapshotTesting"], 18: ["SnapshotTesting"],
//    19: ["Charts"], 20: ["Charts"],
    21: ["Then"], 22: ["Then"],
    23: ["SkeletonView"], 24: ["SkeletonView"],
    25: ["IGListKit"], 26: ["IGListKit"],
    27: ["Swinject"], 28: ["Swinject"],
    29: ["DifferenceKit"], 30: ["DifferenceKit"]
]

let targets: [Target] = (1...30).map { i in
    let name = "ModuleFeature\(i)"
    let dependencies = moduleDependencies[Int(i)]?.map { TargetDependency.external(name: $0) } ?? []
    
    return Target.target(
        name: name,
        destinations: .iOS,
        product: .framework,
        bundleId: "io.example.\(name)",
        infoPlist: .default,
        sources: ["Modules/\(name)/Sources/**"],
        dependencies: dependencies
    )
}

// App target that depends on all module frameworks
let appDependencies: [TargetDependency] = (1...30).map { i in
    let moduleName = "ModuleFeature\(i)"
    return TargetDependency.target(name: moduleName)
}

let appTarget = Target.target(
    name: "App",
    destinations: .iOS,
    product: .app,
    productName: nil,
    bundleId: "io.example.App",
    deploymentTargets: nil,
    infoPlist: .default,
    sources: ["App/Sources/**"],
    resources: nil,
    buildableFolders: [],
    copyFiles: nil,
    headers: nil,
    entitlements: nil,
    scripts: [],
    dependencies: appDependencies,
    settings: nil,
    coreDataModels: [],
    environmentVariables: [:],
    launchArguments: [],
    additionalFiles: [],
    buildRules: [],
    mergedBinaryType: .disabled,
    mergeable: false,
    onDemandResourcesTags: nil,
    metadata: .default
)

let project = Project(
    name: "TuistSPMRepro",
    targets: targets + [appTarget]
)
