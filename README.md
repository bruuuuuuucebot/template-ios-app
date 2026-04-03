# template-ios-app

A production-ready iOS app template using SwiftUI + MVVM architecture.

## Stack

- **UI:** SwiftUI
- **Architecture:** MVVM (Model–View–ViewModel)
- **Linting:** SwiftLint
- **CI:** GitHub Actions (SwiftLint + build placeholder)
- **Minimum iOS:** 17.0

## Project Structure

```
template-ios-app/
├── App/
│   └── TemplateApp.swift          # @main entry point
├── Features/
│   └── Home/
│       ├── HomeView.swift         # SwiftUI View
│       └── HomeViewModel.swift    # ObservableObject ViewModel
└── Core/
    └── Extensions/
        └── View+Extensions.swift  # Shared View extensions
```

## Getting Started

1. **Clone the repo:**
   ```bash
   git clone https://github.com/bruuuuuuucebot/template-ios-app.git
   cd template-ios-app
   ```

2. **Open in Xcode:**
   - Create a new Xcode project targeting iOS 17+
   - Copy the source files from `template-ios-app/` into your project
   - Or use this as a reference for your own MVVM structure

3. **Install SwiftLint:**
   ```bash
   brew install swiftlint
   swiftlint
   ```

## Architecture: MVVM

Each feature lives in `Features/<FeatureName>/` and contains:

- **`<Feature>View.swift`** — SwiftUI view, observes the ViewModel
- **`<Feature>ViewModel.swift`** — `ObservableObject`, owns business logic and state

Shared utilities go in `Core/`.

## CI/CD

GitHub Actions runs on every push and PR to `main`:

1. **SwiftLint** — enforces code style (see `.swiftlint.yml`)
2. **Build (placeholder)** — noted in the workflow; replace with a real `xcodebuild` command once an `.xcodeproj` / `.xcworkspace` exists

> **Note:** Because this template ships without an `.xcodeproj`, the `xcodebuild` step in CI is commented out. After generating your Xcode project, uncomment and update that step with your scheme name.

## SwiftLint

Rules are configured in `.swiftlint.yml`. Key enforced rules:

- No `force_cast` or `force_try`
- Trailing whitespace
- Line length (120 soft / 200 hard)
- File length
- Function body length

Run locally: `swiftlint` or `swiftlint --fix` for autocorrectable violations.

## License

MIT
