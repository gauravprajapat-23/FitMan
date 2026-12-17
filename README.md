# FitMan
Offline-first Android gym companion. Product baseline: [GymForge_PRD.md](GymForge_PRD.md). Active tracker: [DEVELOPMENT_TRACKER.md](DEVELOPMENT_TRACKER.md).

## Foundation status
Development only. Flutter/Dart and Android SDK were unavailable in the implementation workspace. Do not treat this as a working APK. The Drift generator and Android scaffolding must be run and verified before G1. No advertising, billing, networking, or fabricated exercise/food data is integrated.

## Local verification
Install compatible stable Flutter, Android SDK/JDK, and Python 3. From repository root:
```sh
flutter create --platforms=android --org com.gauravprajapat --project-name fitman --no-pub .
flutter pub get
dart run build_runner build --delete-conflicting-outputs
dart format lib test
flutter analyze
flutter test
python3 -m unittest discover -s verification -v
flutter build apk --debug
flutter run
```
Review generated Android manifest immediately: disable automatic backup/data extraction, set final app label and confirm provisional package com.gauravprajapat.fitman. Do not ship before privacy/security and device gates. Commit generated Android project, pubspec.lock and generated Drift code after successful verification; never commit local.properties or keys.
