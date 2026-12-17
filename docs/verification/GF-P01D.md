# GF-P01D verification evidence — 18 December 2026

Branch: `development/fitman-foundation`. Parent:
`083301fddedf84ad41c9ce90546afb56e032ce42`.
Local checks only. No deployment or GitHub Actions invocation.

## Toolchain and network

- Installed official Android NDK r28c (28.2.13676358), matching the Flutter
  SDK; archive SHA-1 `a7b54a5de87fecd125a17d54f73c446199e72a64`
  matched the official Android repository metadata; extraction succeeded.
- Flutter 3.50.3 CLI `pub get --offline` exit 0, using canonical package
  cache/lockfile. Flutter updated the analyzer exclusions for generated
  build and Android platform directories.
- The earlier Gradle Java socket/proxy failure was worked around locally:
  an ephemeral loopback Maven relay retrieves official HTTPS paths on
  Gradle plugin portal, Maven Central, Google Maven and Flutter engine
  repository using certificate-verifying curl, caching responses. Gradle
  uses a temporary init script to map repository URLs in this environment.
  Neither script nor environment-specific proxy configuration is committed.
  No upstream HTTP or TLS verification bypass.
- Local `assembleDebug --no-daemon --info` with the temporary init script
  resolved plugin markers `org.gradle.kotlin.kotlin-dsl:6.5.7` and
  `org.jetbrains.kotlin.jvm:2.2.20` and downloaded transitive Kotlin plugin
  metadata. Full dependency closure and app compilation remain unverified.
  The build advanced through Flutter plugin configuration and resolved the
  Android Gradle Plugin 9.3.1 marker and Kotlin Android 2.4.20 marker.
  Google Maven and Maven Central transitive requests succeeded. The
  bounded 320-second build attempt exited 124 (timeout) during dependency
  resolution; relay logged 95 HTTP 200 responses and 12 HTTP 404
  repository/marker probes. No APK produced. This is not a successful
  Gradle build and not a compiler failure.

## Executed checks

| Check | Result |
|---|---|
| Flutter CLI analyze --no-pub | exit 0, No issues found (4.5s; final recheck 2.7s) |
| Flutter CLI test --no-pub | exit 0, 9/9 host tests passed |
| python3 -m unittest discover -s verification -v | exit 0, 14/14 passed (previous 9 + 5 manifest verifier fixtures) |
| adb devices -l | empty device list |
| Android hardware acceleration device /dev/kvm | unavailable |

The local Flutter commands used the installed SDK's CLI snapshot with
analytics disabled. No Android APK or merged manifest validation is claimed.

## Changes prepared for device acceptance

- `verification/verify_merged_manifest.py`: inspect decoded APK or actual
  merged XML for package ID, backup flags and extraction rules, expected
  permissions and exported components. The five Python tests use synthetic
  XML, not an APK. The allowlist is foundation-specific and not evidence of
  Play policy compliance.
- `integration_test/foundation_restart_test.dart`: isolated synthetic
  profile/settings SQLite fixture and secure-storage namespace. Two
  separate invocations with the same run ID write and then read after
  force-stop; verify differing process IDs and SQLite integrity/FKs and
  clean up the synthetic values. Static analysis passed, Android execution
  pending. Existing Android integration test retains real-plugin
  read/write/delete and app-private DB reopen checks.
- `docs/verification/GF-P01D-runbook.md`: exact build, APK manifest, offline
  launch, force-stop and two-phase test instructions. No testing with real
  user data; no device data clearing.

## Gate decision

G1 remains pending: no debug APK, no inspected merged manifest, no Android
device to execute native storage or cold restart tests. Do not unlock
GF-P02. Host test passes are not substitutes for these gates. App scope
remains 16 screens, local SQLite, no backend/online database.
