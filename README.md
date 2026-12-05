# Flutter App Flavors

[![CI](https://github.com/BobanBaby/Flutter-App-Flavors/actions/workflows/ci.yml/badge.svg)](https://github.com/BobanBaby/Flutter-App-Flavors/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)](https://flutter.dev)

A clean, modern example of **Flutter App Flavors** (`dev` and `prod`) with full native **Android** and **iOS** configuration, compile-time environment injection via `--dart-define-from-file`, and side-by-side app installation support.

## Flavor Matrix

| Property | `dev` | `prod` |
| --- | --- | --- |
| **App Name** | `App Flavors Dev` | `App Flavors` |
| **Android `applicationId`** | `com.example.app_flavors.dev` | `com.example.app_flavors` |
| **iOS Bundle ID** | `com.example.appFlavors.dev` | `com.example.appFlavors` |
| **Theme Seed Color** | Red | Blue |
| **Config File** | `config/dev_config.json` | `config/prod_config.json` |

## Features

- **Side-by-side installation**: Separate Android `applicationId` and iOS `PRODUCT_BUNDLE_IDENTIFIER` plus distinct app names so `dev` and `prod` can be installed on the same device.
- **Compile-time config (`--dart-define-from-file`)**: Environment JSON files in `config/` are injected at compile time instead of being bundled as raw assets in production builds.
- **Type-safe `Flavor` enum & `AppConfig`**: Null-safe Dart 3 configuration provided via `Provider<AppConfig>`.
- **Native Android `productFlavors`**: Configured in `android/app/build.gradle` and `AndroidManifest.xml`.
- **Native iOS Schemes & Build Configurations**: `dev` and `prod` schemes in `ios/Runner.xcodeproj` with dynamic `APP_DISPLAY_NAME` in `Info.plist`.
- **VS Code launch configurations**: Ready-to-run `Dev` and `Prod` profiles in `.vscode/launch.json`.
- **CI & Tests**: Automated `flutter analyze` and `flutter test` via GitHub Actions.

## Project Structure

```text
├── .github/workflows/ci.yml   # GitHub Actions CI (analyze & test)
├── .vscode/launch.json        # VS Code Dev & Prod launch configs
├── android/app/build.gradle   # Android productFlavors (dev, prod)
├── config/
│   ├── dev_config.json        # Development compile-time variables
│   └── prod_config.json       # Production compile-time variables
├── ios/Runner.xcodeproj/      # iOS dev & prod schemes and build configs
├── lib/
│   ├── main.dart              # Default entrypoint (--dart-define=FLAVOR=...)
│   ├── main/
│   │   ├── app_config.dart    # Immutable AppConfig with --dart-define overrides
│   │   ├── app_widget.dart    # Root MaterialApp
│   │   ├── dev_main.dart      # Dev entrypoint
│   │   ├── flavor.dart        # Flavor enum (dev, prod)
│   │   ├── main_common.dart   # Shared bootstrapper
│   │   └── prod_main.dart     # Prod entrypoint
│   └── ui/
│       └── home.dart          # Home screen displaying active flavor & config
└── test/
    └── widget_test.dart       # Unit & widget tests
```

## Running the App

### Using `--flavor` and `--dart-define-from-file` (Recommended)

```bash
# Development
flutter run --flavor dev --dart-define-from-file=config/dev_config.json

# Production
flutter run --flavor prod --dart-define-from-file=config/prod_config.json
```

### Using Flavor Entrypoints

```bash
flutter run --flavor dev -t lib/main/dev_main.dart
flutter run --flavor prod -t lib/main/prod_main.dart
```

### VS Code

Open the **Run and Debug** panel (`Ctrl+Shift+D` / `Cmd+Shift+D`) and select **Dev** or **Prod** from `.vscode/launch.json`.

### Building Release Binaries

```bash
# Android APK
flutter build apk --flavor dev --dart-define-from-file=config/dev_config.json
flutter build apk --flavor prod --dart-define-from-file=config/prod_config.json

# iOS IPA
flutter build ipa --flavor prod --dart-define-from-file=config/prod_config.json
```

## Running Tests & Analysis

```bash
flutter pub get
flutter analyze --no-fatal-infos
flutter test
```

## Adding a New Flavor (e.g. `staging`)

1. Add `staging` to `enum Flavor` in `lib/main/flavor.dart` and `AppConfig.fromFlavor` in `lib/main/app_config.dart`.
2. Add `config/staging_config.json`.
3. Add a `staging` block under `productFlavors` in `android/app/build.gradle`.
4. Duplicate a scheme (`dev.xcscheme` -> `staging.xcscheme`) and add `Debug-staging` / `Release-staging` / `Profile-staging` configurations in Xcode.

## License

This project is licensed under the [MIT License](LICENSE).
