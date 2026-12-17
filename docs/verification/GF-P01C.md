# GF-P01C verification evidence

Base: 49fd667dbecd603b67074409fb31a61c6a4ed4e4. Branch: development/fitman-foundation. Local verification only (no CI).

## Environment and package resolution
- Flutter 3.50.3 / Dart 3.14.3, Android API 36 / build-tools 36.0.0 and JDK 21; official Gradle 9.5.0 distribution downloaded and SHA-256 verified.
- Dart requests to pub.dev failed through the environment's direct path. A temporary localhost relay fetched official HTTPS pub.dev package metadata and archives using the permitted connection; 101 archive SHA-256 hashes independently matched the solver lockfile. Cache copied to canonical pub.dev host and lockfile URL normalized, then `dart pub get --offline` succeeded including SDK integration_test. The two cached transitive packages added by the integration_test resolution are represented by canonical hosted lock entries. No relay or proxy settings committed.
- Resolved Drift 2.36.0, drift_dev 2.36.0, sqlite3 3.9.3, build_runner 2.17.2. Removed obsolete sqlite3_flutter_libs (v2-only library) so sqlite3 v3 native assets are not duplicated.
- Ran `dart run build_runner build`: exit 0, 33 generated outputs. The first run warned KEY is reserved; quoted column in schema and SQL reference, regenerated. Generated Dart SHA-256: 1d4a2895a2ed41a1a131edeb9d1c40c575acd8397069429a96a3b500c9d3b14f.
- Ran `dart analyze`: exit 0, **No issues found!** after fixing typed nullable key, provider binding, lint warnings. Material compatibility import retained for older SDKs (targeted deprecation suppression only).
- Ran Dart format lib test integration_test.

## Regression
Flutter host runner (installed SDK CLI snapshot, test --no-pub --reporter expanded): exit 0, **9 tests passed**. The sqlite3 hook initially failed certificate verification when fetching the official binary; fetched same release artifact with trusted HTTPS, SHA-256 matched sqlite3 package manifest, and placed it in the hook cache (not in repository). Coverage: unit/route/date checks, repository singleton/persistence/default behavior, seed idempotence, one-active-session invariant, real-file profile/settings/taxonomy and schema-constraint reopen, unsupported-schema migration rejection without data loss. No on-device claims.
Python `python3 -m unittest discover -s verification -v`: exit 0, **9 tests passed** (reference SQLite checks + Android source manifest/privacy/signing/wrapper integrity).

## Android build/device blockers
Local Gradle help and assembleDebug exited 1. Failure before app compilation in Flutter SDK included Gradle build: `org.gradle.kotlin.kotlin-dsl` plugin version 6.5.7 cannot resolve from Gradle Central Plugin Repository; verbose diagnostic: `java.net.SocketException: Network is unreachable` from Java proxy connection. Official artifact URL responds to curl, but Gradle cannot resolve its dependencies. No APK created; no merged manifest inspected. Do not downgrade Flutter or Gradle arbitrarily to claim success.
`adb devices -l` returned empty list. New `integration_test/foundation_persistence_test.dart` checks Android app-private file reopen and actual plugin secure-storage roundtrip, not executed. Cold restart, Android Keystore behavior and manifest/device acceptance still pending. Database uses SQLite, not whole-database encryption.
## Resume
Run README build commands with working Gradle connectivity, ensure Android SDK/NDK licenses/install, inspect merged manifest and install debug APK. Run `flutter test integration_test/foundation_persistence_test.dart -d <device-id>`; then verify force-stop/relaunch persistence and keys on an actual device. G1 is not accepted until these gates pass.
