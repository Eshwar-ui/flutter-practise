# Flutter Commands Cheat Sheet

A clean reference file for commonly used Flutter commands.

> Use this file as `Flutter_Commands.md` in your project documentation, GitHub README, or learning notes.

---

## Table of Contents

1. [Flutter Setup & Doctor Commands](#1-flutter-setup--doctor-commands)
2. [Project Creation Commands](#2-project-creation-commands)
3. [Run App Commands](#3-run-app-commands)
4. [Device Commands](#4-device-commands)
5. [Clean & Repair Commands](#5-clean--repair-commands)
6. [Package / Dependency Commands](#6-package--dependency-commands)
7. [Build Commands](#7-build-commands)
8. [Testing Commands](#8-testing-commands)
9. [Analyze & Format Commands](#9-analyze--format-commands)
10. [Flutter Upgrade & Channel Commands](#10-flutter-upgrade--channel-commands)
11. [Platform Enable / Disable Commands](#11-platform-enable--disable-commands)
12. [Assets & Icons Commands](#12-assets--icons-commands)
13. [Firebase Commands for Flutter](#13-firebase-commands-for-flutter)
14. [Useful Dart Commands](#14-useful-dart-commands)
15. [Pub.dev Package Publishing Commands](#15-pubdev-package-publishing-commands)
16. [Common Error Fix Commands](#16-common-error-fix-commands)
17. [Quick Daily Workflow](#17-quick-daily-workflow)

---

# 1. Flutter Setup & Doctor Commands

## Check Flutter installation

```bash
flutter doctor
```

Checks Flutter installation, Android Studio, VS Code, connected devices, licenses, and platform setup.

## Check detailed Flutter setup

```bash
flutter doctor -v
```

Shows detailed information about your Flutter SDK, Dart SDK, Android toolchain, IDEs, and devices.

## Accept Android licenses

```bash
flutter doctor --android-licenses
```

Use this when Flutter says Android licenses are not accepted.

## Check Flutter version

```bash
flutter --version
```

Shows your current Flutter and Dart SDK versions.

## Show Flutter help

```bash
flutter --help
```

Shows all available Flutter command options.

---

# 2. Project Creation Commands

## Create a new Flutter project

```bash
flutter create app_name
```

Example:

```bash
flutter create habit_tracker
```

## Create project with custom organization name

```bash
flutter create --org com.example app_name
```

Example:

```bash
flutter create --org com.eshwar habit_tracker
```

This affects Android package name and iOS bundle identifier.

## Create project for specific platforms

```bash
flutter create --platforms=android,ios app_name
```

Other platform options:

```bash
flutter create --platforms=android,ios,web,windows,macos,linux app_name
```

## Create a Flutter package

```bash
flutter create --template=package package_name
```

## Create a Flutter plugin

```bash
flutter create --template=plugin plugin_name
```

## Create plugin with platforms

```bash
flutter create --template=plugin --platforms=android,ios plugin_name
```

## Create project in current folder

```bash
flutter create .
```

Useful when your folder already exists.

---

# 3. Run App Commands

## Run Flutter app

```bash
flutter run
```

Runs the app on the selected connected device.

## Run app on a specific device

```bash
flutter run -d device_id
```

Example:

```bash
flutter run -d chrome
```

```bash
flutter run -d emulator-5554
```

## Run app in release mode

```bash
flutter run --release
```

## Run app in profile mode

```bash
flutter run --profile
```

## Run app in debug mode

```bash
flutter run --debug
```

Debug mode is the default mode.

## Run app with flavor

```bash
flutter run --flavor dev
```

Example with target file:

```bash
flutter run --flavor dev -t lib/main_dev.dart
```

## Run app with Dart defines

```bash
flutter run --dart-define=API_URL=https://api.example.com
```

Multiple defines:

```bash
flutter run --dart-define=API_URL=https://api.example.com --dart-define=ENV=dev
```

## Run app using Dart define file

```bash
flutter run --dart-define-from-file=env/dev.json
```

## Hot reload

Press this in terminal while app is running:

```txt
r
```

## Hot restart

Press this in terminal while app is running:

```txt
R
```

## Quit running app

Press this in terminal:

```txt
q
```

---

# 4. Device Commands

## List connected devices

```bash
flutter devices
```

## List available emulators

```bash
flutter emulators
```

## Launch emulator

```bash
flutter emulators --launch emulator_id
```

Example:

```bash
flutter emulators --launch Pixel_7_API_35
```

## Run on Chrome

```bash
flutter run -d chrome
```

## Run on Edge

```bash
flutter run -d edge
```

## Run on Windows desktop

```bash
flutter run -d windows
```

## Run on macOS desktop

```bash
flutter run -d macos
```

## Run on Linux desktop

```bash
flutter run -d linux
```

---

# 5. Clean & Repair Commands

## Clean Flutter project

```bash
flutter clean
```

Deletes build files and temporary generated files.

## Get packages again after clean

```bash
flutter pub get
```

## Common clean restart flow

```bash
flutter clean
flutter pub get
flutter run
```

## Repair pub cache

```bash
flutter pub cache repair
```

Useful when packages are corrupted.

## Clear Dart/Flutter generated files manually

```bash
flutter clean
rm -rf .dart_tool
flutter pub get
```

Windows PowerShell:

```powershell
flutter clean
Remove-Item -Recurse -Force .dart_tool
flutter pub get
```

---

# 6. Package / Dependency Commands

## Install dependencies

```bash
flutter pub get
```

Run this after editing `pubspec.yaml`.

## Add a package

```bash
flutter pub add package_name
```

Example:

```bash
flutter pub add provider
```

## Add dev dependency

```bash
flutter pub add dev:package_name
```

Example:

```bash
flutter pub add dev:flutter_launcher_icons
```

## Remove a package

```bash
flutter pub remove package_name
```

Example:

```bash
flutter pub remove provider
```

## Upgrade packages

```bash
flutter pub upgrade
```

## Upgrade packages to latest major versions

```bash
flutter pub upgrade --major-versions
```

## Check outdated packages

```bash
flutter pub outdated
```

## Run package executable

```bash
flutter pub run package_name
```

Newer Dart style:

```bash
dart run package_name
```

Example:

```bash
dart run build_runner build
```

---

# 7. Build Commands

## Build Android APK

```bash
flutter build apk
```

## Build split APKs by ABI

```bash
flutter build apk --split-per-abi
```

Creates smaller APKs for different CPU architectures.

## Build Android App Bundle

```bash
flutter build appbundle
```

Use this for Google Play Store upload.

## Build iOS app

```bash
flutter build ios
```

Requires macOS and Xcode.

## Build iOS without code signing

```bash
flutter build ios --no-codesign
```

## Build web app

```bash
flutter build web
```

## Build web app with custom renderer

```bash
flutter build web --web-renderer canvaskit
```

```bash
flutter build web --web-renderer html
```

## Build Windows app

```bash
flutter build windows
```

## Build macOS app

```bash
flutter build macos
```

## Build Linux app

```bash
flutter build linux
```

## Build with flavor

```bash
flutter build apk --flavor dev -t lib/main_dev.dart
```

```bash
flutter build appbundle --flavor prod -t lib/main_prod.dart
```

## Build release APK with Dart define

```bash
flutter build apk --release --dart-define=ENV=production
```

## Build release appbundle with Dart define file

```bash
flutter build appbundle --release --dart-define-from-file=env/prod.json
```

---

# 8. Testing Commands

## Run all tests

```bash
flutter test
```

## Run a specific test file

```bash
flutter test test/widget_test.dart
```

## Run tests with coverage

```bash
flutter test --coverage
```

## Run integration tests

```bash
flutter test integration_test
```

## Run integration test on device

```bash
flutter test integration_test/app_test.dart -d device_id
```

---

# 9. Analyze & Format Commands

## Analyze project

```bash
flutter analyze
```

Finds code issues, warnings, and lint errors.

## Format Dart code

```bash
dart format .
```

## Format specific folder

```bash
dart format lib
```

## Check formatting without changing files

```bash
dart format --output=none --set-exit-if-changed .
```

## Apply automated Flutter fixes

```bash
dart fix --apply
```

## Preview available fixes

```bash
dart fix --dry-run
```

---

# 10. Flutter Upgrade & Channel Commands

## Upgrade Flutter SDK

```bash
flutter upgrade
```

## Check current Flutter channel

```bash
flutter channel
```

## Switch to stable channel

```bash
flutter channel stable
flutter upgrade
```

## Switch to beta channel

```bash
flutter channel beta
flutter upgrade
```

## Downgrade Flutter

```bash
flutter downgrade
```

## Check Flutter SDK path

```bash
flutter doctor -v
```

Look for the Flutter installation path in the output.

---

# 11. Platform Enable / Disable Commands

## Enable web support

```bash
flutter config --enable-web
```

## Enable Windows desktop support

```bash
flutter config --enable-windows-desktop
```

## Enable macOS desktop support

```bash
flutter config --enable-macos-desktop
```

## Enable Linux desktop support

```bash
flutter config --enable-linux-desktop
```

## Disable web support

```bash
flutter config --no-enable-web
```

## Check config

```bash
flutter config
```

---

# 12. Assets & Icons Commands

## Generate app icons

First add package:

```bash
flutter pub add dev:flutter_launcher_icons
```

Then run:

```bash
dart run flutter_launcher_icons
```

Older style:

```bash
flutter pub run flutter_launcher_icons
```

## Generate native splash screen

First add package:

```bash
flutter pub add dev:flutter_native_splash
```

Then run:

```bash
dart run flutter_native_splash:create
```

Remove splash:

```bash
dart run flutter_native_splash:remove
```

## Generate code using build_runner

```bash
dart run build_runner build
```

## Watch generated files

```bash
dart run build_runner watch
```

## Delete conflicting generated files

```bash
dart run build_runner build --delete-conflicting-outputs
```

---

# 13. Firebase Commands for Flutter

## Install Firebase CLI

```bash
npm install -g firebase-tools
```

## Login to Firebase

```bash
firebase login
```

## Check Firebase projects

```bash
firebase projects:list
```

## Install FlutterFire CLI

```bash
dart pub global activate flutterfire_cli
```

## Configure Firebase in Flutter project

```bash
flutterfire configure
```

## Configure with project ID

```bash
flutterfire configure --project=your-project-id
```

## Initialize Firebase hosting

```bash
firebase init hosting
```

## Deploy Firebase hosting

```bash
firebase deploy
```

## Deploy only hosting

```bash
firebase deploy --only hosting
```

---

# 14. Useful Dart Commands

## Check Dart version

```bash
dart --version
```

## Run Dart file

```bash
dart run file_name.dart
```

Example:

```bash
dart run bin/main.dart
```

## Create Dart console project

```bash
dart create project_name
```

## Get Dart dependencies

```bash
dart pub get
```

## Add Dart package

```bash
dart pub add package_name
```

## Upgrade Dart packages

```bash
dart pub upgrade
```

## Publish Dart/Flutter package dry run

```bash
dart pub publish --dry-run
```

## Publish package

```bash
dart pub publish
```

---

# 15. Pub.dev Package Publishing Commands

## Check package before publishing

```bash
dart pub publish --dry-run
```

## Publish package

```bash
dart pub publish
```

## Login/authentication issue fix

```bash
dart pub token add https://pub.dev
```

## Check package score locally

```bash
dart pub publish --dry-run
```

## Important files before publishing

Make sure these files are ready:

```txt
README.md
CHANGELOG.md
LICENSE
pubspec.yaml
example/
```

---

# 16. Common Error Fix Commands

## After changing pubspec.yaml

```bash
flutter pub get
```

## After Gradle or Android changes

```bash
flutter clean
flutter pub get
flutter run
```

## When dependencies conflict

```bash
flutter pub outdated
flutter pub upgrade
```

## When generated files conflict

```bash
dart run build_runner build --delete-conflicting-outputs
```

## When Android licenses are missing

```bash
flutter doctor --android-licenses
```

## When device is not detected

```bash
flutter devices
adb devices
```

## Restart ADB

```bash
adb kill-server
adb start-server
adb devices
```

## When web build has old cache

```bash
flutter clean
flutter build web
```

## When iOS pods issue happens

```bash
cd ios
pod install
cd ..
flutter run
```

If pods still fail:

```bash
cd ios
pod deintegrate
pod install
cd ..
flutter run
```

---

# 17. Quick Daily Workflow

## Starting work on an existing Flutter project

```bash
git pull
flutter pub get
flutter run
```

## After adding new package

```bash
flutter pub get
flutter run
```

## Before pushing code

```bash
dart format .
flutter analyze
flutter test
git add .
git commit -m "Your commit message"
git push
```

## Before creating release build

```bash
flutter clean
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

For Play Store:

```bash
flutter build appbundle --release
```

---

# Bonus: Most Used Flutter Commands

```bash
flutter doctor
flutter doctor -v
flutter create app_name
flutter pub get
flutter pub add package_name
flutter run
flutter devices
flutter clean
flutter analyze
flutter test
flutter build apk
flutter build appbundle
flutter build web
flutter upgrade
flutter channel
```

---

# Notes

- Use `flutter` commands for Flutter projects.
- Use `dart` commands for pure Dart tools, formatting, fixes, and code generation.
- Use `flutter build appbundle` for Google Play Store.
- Use `flutter build apk` for direct Android APK sharing.
- Use `flutter build web` for website deployment.
- Always run `flutter doctor` when setup errors happen.
