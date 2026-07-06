# AGENTS.md

## Cursor Cloud specific instructions

### What this project is
This repository is a single **native iOS app** — `Food Detective` — located in `ios/`
(`ios/FoodDetective.xcodeproj`). It is a SwiftUI game (spot the "traps" on food labels).
The root `rork.json` declares one app: `{ name: "Food Detective", path: "ios", framework: "swift" }`.

### Critical environment limitation (read first)
The app **cannot be built, run, linted, or tested in the Cursor Cloud (Linux) environment.**
It is an Apple-platform app that requires **macOS + Xcode 16 + the iOS 18 SDK + an iOS Simulator**:

- Every source file imports Apple-only frameworks (`SwiftUI`, `UIKit`, `Observation`, and the
  `Testing` framework for unit tests). These do not exist on Linux.
- There is no `xcodebuild`/`swift`/`swiftc` on this Linux VM, and installing the Swift Linux
  toolchain would not help because the Apple UI frameworks above are unavailable off-platform.
- Deployment target is iOS 18.0; there is no companion backend, web app, or Android target.

Do **not** attempt to install a Swift toolchain, or add Docker/servers, to "make it run" on Linux —
it is not possible. On Cloud (Linux) you can still do source-level work: read/edit Swift files,
review diffs, and reason about the code. Build/run/test verification must happen on macOS.

### There are no dependencies to install
This project uses **no package manager** (no CocoaPods `Podfile`, no Swift Package Manager
`Package.swift`, no Carthage). All dependencies are Apple system frameworks bundled with Xcode,
and all game content is embedded JSON (`ios/FoodDetective/Services/FoodWorldData.swift`).
The startup update script is therefore intentionally a no-op.

### How to build / run / test (macOS + Xcode only)
Open in Xcode: open `ios/FoodDetective.xcodeproj`, pick the `FoodDetective` scheme + an iOS 18
Simulator, then Run (⌘R). On first launch the app shows onboarding, then the home skill map.

CLI equivalents (run on macOS; adjust the simulator name/OS to one that is installed):

```bash
cd ios
# Build
xcodebuild -project FoodDetective.xcodeproj -scheme FoodDetective \
  -destination 'platform=iOS Simulator,name=iPhone 16,OS=18.0' build
# Test (unit target FoodDetectiveTests + UI target FoodDetectiveUITests)
xcodebuild test -project FoodDetective.xcodeproj -scheme FoodDetective \
  -destination 'platform=iOS Simulator,name=iPhone 16,OS=18.0'
```

### Lint
No linter is configured (no `.swiftlint.yml`/SwiftFormat config). Rely on Xcode compiler warnings.
