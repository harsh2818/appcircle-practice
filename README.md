# Appcircle Practice

A simple Flutter demo app for practicing the deployment workflow:

**Flutter source code → GitHub → Appcircle → signed Android AAB → Google Play Internal Testing**

This is a test/demo application only. It has a single screen with a counter button and no backend, Firebase, authentication, or external APIs.

## App details

| Field | Value |
| --- | --- |
| App name | Appcircle Practice |
| Package / application ID | `com.harsh.appcirclepractice` |
| Version name | `1.0.0` |
| Version code | `1` |

## Install dependencies

```bash
flutter pub get
```

## Run the app locally

Connect an Android device or start an emulator, then:

```bash
flutter run
```

## Build an Android release APK

```bash
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

## Build an Android App Bundle (.aab)

```bash
flutter build appbundle --release
```

Output: `build/app/outputs/bundle/release/app-release.aab`

This `.aab` is what Appcircle / Google Play Internal Testing typically consumes.

## Where the Android application / package ID is configured

- **Primary:** `android/app/build.gradle.kts`
  - `namespace = "com.harsh.appcirclepractice"`
  - `applicationId = "com.harsh.appcirclepractice"`
- **Kotlin package:** `android/app/src/main/kotlin/com/harsh/appcirclepractice/MainActivity.kt`

## Where version name / version code are configured

- **Primary:** `pubspec.yaml`
  - `version: 1.0.0+1`
  - Version name = `1.0.0` (before `+`)
  - Version code = `1` (after `+`)
- Android reads these via Flutter Gradle values in `android/app/build.gradle.kts`:
  - `versionName = flutter.versionName`
  - `versionCode = flutter.versionCode`

You can also override at build time:

```bash
flutter build appbundle --release --build-name=1.0.0 --build-number=1
```
