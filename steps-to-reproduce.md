# Steps to Reproduce

## Prerequisites

- macOS with Xcode installed
- mise installed (https://mise.jdx.dev/)

## Reproduction Steps

1. **Clone/navigate to the repository**
   ```bash
   cd /Users/artemzhuravlev/Projects/tuist-spm-repro
   ```

2. **Install Tuist via mise**
   ```bash
   mise install
   ```

3. **Install SPM dependencies (XcodeProj-based)**
   ```bash
   mise exec -- tuist install
   ```
   
   Expected: Tuist downloads packages and generates individual .xcodeproj files in `Tuist/.build/tuist-derived/`

4. **Generate Xcode workspace**
   ```bash
   mise exec -- tuist generate
   ```
   
   Expected: Generates `TuistSPMRepro.xcworkspace`

5. **Open workspace in Xcode**
   ```bash
   open TuistSPMRepro.xcworkspace
   ```

6. **Build the workspace**
   - Wait for "Resolving package dependencies" to complete
   - Select any scheme (e.g., ModuleFeature01)
   - Press Cmd+B to build

## Expected Result

Build fails with multiple "no such module" errors for external SPM packages.

Example errors:
```
error: no such module 'Alamofire'
error: no such module 'RxSwift'
error: no such module 'Kingfisher'
...
```

## Root Cause

External frameworks are referenced with `sourceTree = BUILT_PRODUCTS_DIR` in the main project, but each SPM package builds into its own DerivedData directory (e.g., `DerivedData/RxSwift-xxx/`). The main project looks for frameworks in its own DerivedData (e.g., `DerivedData/TuistSPMRepro-xxx/`), so frameworks are not found.

## Artifacts to Collect

See `COLLECT_LOGS.md` for instructions on collecting logs and artifacts for the issue.
