# Flutter App Flavors

[![CI](https://github.com/BobanBaby/Flutter-App-Flavors/actions/workflows/ci.yml/badge.svg)](https://github.com/BobanBaby/Flutter-App-Flavors/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)](https://flutter.dev)

A clean, modern example of **Flutter App Flavors** (`dev` and `prod`) with full native **Android** and **iOS** configuration, compile-time environment injection via `--dart-define-from-file`, and side-by-side app installation support.

## Features

- **Side-by-side installation**: Separate bundle/application IDs (`com.example.app_flavors.dev` vs `com.example.app_flavors`) and app names (`App Flavors Dev` vs `App Flavors`).
- **Compile-time config (`--dart-define-from-file`)**: Environment JSON files in `config/` are injected at compile time instead of being bundled as raw assets in production builds.
- **Type-safe `Flavor` enum & `AppConfig`**: Null-safe Dart 3 configuration with `Provider<AppConfig>`.
- **Native Android `productFlavors`** in `android/app/build.gradle`.
- **Native iOS Schemes & Build Configurations** (`dev` and `prod` schemes in `ios/Runner.xcodeproj`).
- **VS Code launch configurations** in `.vscode/launch.json`.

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

### Building Release Binaries

```bash
# Android APK
flutter build apk --flavor dev --dart-define-from-file=config/dev_config.json
flutter build apk --flavor prod --dart-define-from-file=config/prod_config.json

# iOS IPA
flutter build ipa --flavor prod --dart-define-from-file=config/prod_config.json
```

## Adding a New Flavor (e.g. `staging`)

1. Add `staging` to `enum Flavor` in `lib/main/flavor.dart` and `AppConfig.fromFlavor` in `lib/main/app_config.dart`.
2. Add `config/staging_config.json`.
3. Add a `staging` block under `productFlavors` in `android/app/build.gradle`.
4. Duplicate a scheme (`dev.xcscheme` -> `staging.xcscheme`) and add `Debug-staging` / `Release-staging` / `Profile-staging` configurations in Xcode.
