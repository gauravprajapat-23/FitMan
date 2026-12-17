# GF-P01D local Android acceptance runbook

Use a dedicated clean Android API 24+ test emulator/device (prefer API 36 for
the initial gate), with Flutter 3.50.3, Java 21, Android SDK 36 and NDK
28.2.13676358. Do not use a device containing real FitMan data. Commands
below are Bash; Windows users can use the same Flutter/adb commands in
PowerShell with their SDK paths.

## 1. Compile and inspect the actual APK

```bash
flutter pub get
dart run build_runner build
flutter analyze
flutter test
python3 -m unittest discover -s verification -v
flutter build apk --debug
APK=build/app/outputs/flutter-apk/app-debug.apk
test -s "$APK"
sha256sum "$APK"
apkanalyzer manifest print "$APK" > /tmp/fitman-debug-manifest.xml
python3 verification/verify_merged_manifest.py /tmp/fitman-debug-manifest.xml
```

Use `apkanalyzer` from installed Android SDK command-line tools (add its
directory to PATH). If unavailable, inspect the Gradle-generated debug
merged manifest under `build/app/intermediates/merged_manifests/` using
the same verifier. Record which input was used; do not substitute the
source manifest. Inspect the packaged backup rules resource and record
permissions, debuggable status, min/target SDK, package and APK SHA-256.
The verifier uses a deliberately small foundation-only permission and
export allowlist. Investigate unexpected plugin contributions, rather
than blindly adding exemptions.

## 2. Device offline launch

```bash
adb devices -l
adb -s DEVICE_SERIAL install -r "$APK"
adb -s DEVICE_SERIAL shell am start -W -n com.gauravprajapat.fitman/.MainActivity
```

Replace DEVICE_SERIAL with a real test-device serial. Disable Wi-Fi and
mobile data on the device via its UI. Confirm the actual app starts
without network, no boot error or blank screen, and displays its intended
foundation destination. Force-stop and relaunch; record observations,
device model/API and any scoped crash logs. Never clear app data to make
a recovery test pass. Use USB/local emulator ADB, not Wi-Fi ADB.

## 3. Android native persistence and true process restart

Keep internet disabled on the test device; the development workstation may
need Internet to compile. Integration test builds replace the debug APK
on the dedicated device. These tests use isolated synthetic SQLite files
and secure-storage namespaces rather than the actual user's profile.

```bash
flutter test integration_test/foundation_persistence_test.dart -d DEVICE_SERIAL --no-uninstall
RUN_ID="gf-$(date +%s)-$$"
flutter test integration_test/foundation_restart_test.dart -d DEVICE_SERIAL --no-uninstall \
  --dart-define=FITMAN_PROBE_ID="$RUN_ID" --dart-define=FITMAN_PROBE_PHASE=write
adb -s DEVICE_SERIAL shell am force-stop com.gauravprajapat.fitman
flutter test integration_test/foundation_restart_test.dart -d DEVICE_SERIAL --no-uninstall \
  --dart-define=FITMAN_PROBE_ID="$RUN_ID" --dart-define=FITMAN_PROBE_PHASE=verify
```

Both phases must pass with the same unique ID. The second process checks
a different PID, reads the stored profile/settings and secure value,
runs SQLite foreign-key/integrity checks, deletes the synthetic secure
value and fixture directory. A failed run can leave isolated synthetic
data for diagnosis; use a fresh ID next time. Do not uninstall or clear
data between phases. The test validates persistence through process
replacement, not proof of hardware-backed encryption or billing
entitlements.

Finally reinstall the ordinary debug APK and recheck offline launch.
Record exact commands, exit statuses, APK SHA, device API, manifest
results and test output in the tracker. G1 requires all mandatory
acceptance criteria; no GF-P02 work until it passes.
