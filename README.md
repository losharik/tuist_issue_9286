# Tuist SPM XcodeProj-based Integration Reproduction

This repository demonstrates an issue with Tuist's XcodeProj-based SPM integration where external dependencies fail to build with "no such module" errors.

## Structure

- `Tuist/Package.swift` — 15 external SPM packages (XcodeProj-based integration)
- `Project.swift` — 30 framework targets using `.external(name:)` dependencies
- `Modules/ModuleFeatureXX/` — 30 module directories with stub implementations
- `.mise.toml` — Tuist version configuration

## Package Distribution

Each pair of modules imports a different external package:
- ModuleFeature01-02: Alamofire
- ModuleFeature03-04: RxSwift
- ModuleFeature05-06: Kingfisher
- ModuleFeature07-08: SnapKit
- ModuleFeature09-10: Moya
- ModuleFeature11-12: SwiftyJSON
- ModuleFeature13-14: PromiseKit
- ModuleFeature15-16: Lottie
- ModuleFeature17-18: SnapshotTesting
- ModuleFeature19-20: Charts
- ModuleFeature21-22: Then
- ModuleFeature23-24: SkeletonView
- ModuleFeature25-26: IGListKit
- ModuleFeature27-28: Swinject
- ModuleFeature29-30: DifferenceKit

## Quick Start

See `steps-to-reproduce.md` for detailed reproduction steps.

## Related Issue

https://github.com/tuist/tuist/issues/9286
