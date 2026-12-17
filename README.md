# FitMan

Offline-first Android gym companion. [Product baseline](GymForge_PRD.md) · [Development tracker](DEVELOPMENT_TRACKER.md) · [GF-P01B verification](docs/verification/GF-P01B.md).

Development build only. Android host scaffold from Flutter 3.50.3 stable templates, provisional package com.gauravprajapat.fitman. Android 24+ proposed/36 compile target, Java 21 tested as installed. No backend, account, ads or fabricated fitness records. Dependency resolution, Drift generation, and host analysis/tests passed. GF-P03 includes offline onboarding, profile setup, dashboard base, local preferences, and a 150-record draft exercise library with search, filters, favorites and custom exercises. Draft exercise guidance requires independent review before release. Android APK/native device verification is paused by owner direction; see [GF-P03 verification](docs/verification/GF-P03.md).

## Local development

Install a compatible Flutter SDK (3.50.3 tested as installed), Android SDK/API 36, required build tools/NDK and JDK. From repository root:

```sh
flutter doctor -v
flutter pub get
dart run build_runner build
dart format lib test
flutter analyze
flutter test
python3 -m unittest discover -s verification -v
```

Android APK building and native device checks are deferred until the owner resumes that work; the [Android acceptance runbook](docs/verification/GF-P01D-runbook.md) remains available.

Never commit local.properties, signing keys or passwords. The default launcher art is for development only. Release signing deliberately unset; do not publish until all PRD gates are accepted. Android manifest disables cloud backup/device transfer of private app data; verify the merged manifest and real-device behavior. Secure-storage adapter is not full database encryption. pubspec.lock and generated Drift code are checked in; regenerate after schema changes.
