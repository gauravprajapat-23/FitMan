# GF-P01B — Foundation verification

Base commit: c257792076761ee7dd35b24f686bc7efa9a1300d. Development branch only.

## Actual toolchain and checks
- Flutter stable 3.50.3, Dart 3.14.3: official Linux archive SHA-256 matched release manifest; flutter --version succeeded.
- JDK 21.0.13.1. Android command-line tools archive was checksum verified; its new SDK manager could not download the Android CLI (connection refused). Installed API 36 platform, platform-tools and build-tools 36.0.0 from official repository archives, checking listed SHA-1 checksums.
- Flutter's cloud-environment detection attempted an unnecessary metadata request, blocked by environment policy. Source inspection identified the bot detector; explicit bot mode and analytics suppression avoid that probe. Flutter create remained stalled and was interrupted. Android project was rendered from the downloaded Flutter SDK's official Kotlin/Android templates with SDK default Gradle/AGP/Kotlin versions, not falsely claimed as successful CLI generation.
- Online Dart pub get: timed out while resolving dependency versions; verbose logs show repeated pub.dev package HTTP lookups. Offline dependency resolution exit 69: build_runner not cached. Lockfile and generated database file are not present. No Flutter analyzer/test/build success claimed.
- Dart format lib test succeeded (warnings about unresolved lints package), 12 files formatted.
- Python standard-library regression: 9 passed. Includes the 6 original schema tests and 3 scaffold tests (privacy XML, package/signing configuration and wrapper JAR integrity).
- adb devices -l succeeded, empty device list. No Android emulator/device acceptance and no AAB/APK.
- Typed profile/settings repositories use generated Drift table types and transaction-safe singleton updates. Tests authored but not executed. Platform secure store defaults use secure-storage plugin, resetOnError false; excludes all app data from automatic cloud/device-transfer backups. Native merged manifest and on-device Keystore roundtrip still unverified.

## Resume
On a machine with working Flutter pub + Gradle access, run the README commands. Confirm JDK/SDK/NDK and Gradle compatibility, generate Drift schema, fix any compile diagnostics, run Flutter tests, inspect merged manifest, then install debug APK/verify startup and persistence. Never commit credentials or a debug-signed release build. No CI or publication.
