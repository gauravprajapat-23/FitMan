"""Verify decoded APK or Gradle merged manifest XML, not source-only XML."""
import argparse
import xml.etree.ElementTree as ET
from pathlib import Path

NS = "{http://schemas.android.com/apk/res/android}"
PACKAGE = "com.gauravprajapat.fitman"
BASE_PERMISSIONS = {
    "android.permission.INTERNET",  # Flutter debug transport only
    "android.permission.ACCESS_NETWORK_STATE",
    "android.permission.USE_BIOMETRIC",
    "android.permission.USE_FINGERPRINT",
    PACKAGE + ".DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION",
}


def violations(root):
    errors = []
    if root.tag != "manifest" or root.get("package") != PACKAGE:
        errors.append("Unexpected or missing merged application ID")
    app = root.find("application")
    if app is None:
        return errors + ["Missing application"]
    for attr, value in {"allowBackup": "false", "fullBackupContent": "false"}.items():
        if app.get(NS + attr) != value:
            errors.append(f"application {attr} must be {value}")
    if app.get(NS + "dataExtractionRules") != "@xml/data_extraction_rules":
        errors.append("Data extraction rules missing or unexpected")
    if app.get(NS + "usesCleartextTraffic") == "true":
        errors.append("Application explicitly enables cleartext traffic")
    for perm in list(root.findall("uses-permission")) + list(root.findall("uses-permission-sdk-23")):
        name = perm.get(NS + "name")
        if name not in BASE_PERMISSIONS:
            errors.append(f"Unexpected permission: {name}")
    launchers = []
    for node in app:
        if node.tag not in {"activity", "activity-alias", "service", "receiver", "provider"}:
            continue
        name = node.get(NS + "name", "")
        exported = node.get(NS + "exported")
        main = node.tag == "activity" and name in {".MainActivity", PACKAGE + ".MainActivity"}
        if main:
            launchers.append(node)
            if exported != "true" or not any(
                any(a.get(NS + "name") == "android.intent.action.MAIN" for a in f.findall("action"))
                and any(c.get(NS + "name") == "android.intent.category.LAUNCHER" for c in f.findall("category"))
                for f in node.findall("intent-filter")
            ):
                errors.append("MainActivity is not an exported MAIN/LAUNCHER")
        elif exported == "true":
            # AndroidX baseline profile tooling, protected by the system DUMP permission.
            if not (node.tag == "receiver" and name == "androidx.profileinstaller.ProfileInstallReceiver"
                    and node.get(NS + "permission") == "android.permission.DUMP"):
                errors.append(f"Unexpected exported component: {name}")
        elif exported is None and (node.find("intent-filter") is not None or node.tag == "provider"):
            errors.append(f"Missing explicit exported setting: {name}")
    if len(launchers) != 1:
        errors.append("Expected exactly one MainActivity")
    return errors


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("manifest", type=Path)
    args = parser.parse_args()
    errors = violations(ET.parse(args.manifest).getroot())
    if errors:
        print("\n".join(errors))
        return 1
    print("PASS: merged manifest baseline (identity, backup, permissions, exports)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
