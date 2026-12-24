# Hamyon
[![CI](https://github.com/temurz/hamyon-ios/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/temurz/hamyon-ios/actions/workflows/ci.yml)

An iOS app for tracking income and expenses.
## Goal
A learning project to practice senior-level iOS engineering: modular architecture, Swift 6 concurrency and testing.
## Architecture
```mermaid
graph TD   
Hamyon --> DataLayer & DesignSystem & Domain & KeychainKit & Transactions
Transactions --> Domain & DesignSystem 
DataLayer --> Networking & Persistence & Domain

subgraph Core
    Networking
    Persistence
    KeychainKit
end
```
Domain layer does not depend on any other layers, because it owns the abstraction, the repository protocol, and DataLayer implements it. Domain declares no dependencies, so SPM won't let it import other modules and SwiftLint prevents importing system frameworks such as UIKit, SwiftUI, CoreData etc.

## Design system
Component catalog in light and dark mode:

<img src="docs/images/catalog-light.png" width="250"> <img src="docs/images/catalog-dark.png" width="250">

## Tech stack
Swift 6, SPM, Swift Testing, SwiftLint, GitHub Actions.

## Requirements
Xcode 27.2+, iOS 17+

## Getting started
Clone the project: 
```bash
git clone https://github.com/temurz/hamyon-ios.git
```
Open Hamyon.xcodeproj, choose scheme Hamyon, ⌘R.
## Testing & linting
Testing the app: 
```bash
xcodebuild test -scheme Hamyon -destination 'platform=iOS Simulator,name=iPhone 18 Pro'
```
Domain, Core, DataLayer are tested with(run from each package folder, e.g.):
```bash
cd Packages/Domain && swift test 
```
DesignSystem and Features are tested with:
```bash 
cd Packages/DesignSystem && xcodebuild test -scheme DesignSystem-Package -destination 'platform=iOS Simulator,name=iPhone 18 Pro'
```

```bash
cd Packages/Features && xcodebuild test -scheme Features -destination 'platform=iOS Simulator,name=iPhone 18 Pro'
```

Linter: swiftlint
## Roadmap

- [x] **Stage 0: Setup.** SPM modules, Git workflow, SwiftLint
- [x] **Stage 1: Design system.** Tokens, components, snapshot tests
- [x] **Stage 2: CI.** GitHub Actions: lint and tests on every pull request
- [ ] **Stage 3: Domain.** Clean Architecture, unit tests, TDD
- [ ] **Stage 4: Data & security.** Core Data, concurrency, migrations, Keychain, data protection
- [ ] **Stage 5: Screens.** UIKit + SwiftUI, MVVM, Coordinators
- [ ] **Stage 6: Networking.** async/await, error handling, caching, Combine
- [ ] **Stage 7: Testing & quality.** UI tests, code coverage, accessibility
- [ ] **Stage 8: Release.** Fastlane, TestFlight
- [ ] **Stage 9: Extras.** Face ID, widget, charts, profiling

