import unittest
import xml.etree.ElementTree as ET

from verify_merged_manifest import NS, PACKAGE, violations


def fixture():
    return ET.fromstring(f'''<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="{PACKAGE}">
    <uses-permission android:name="android.permission.INTERNET"/>
    <application android:allowBackup="false" android:fullBackupContent="false"
        android:dataExtractionRules="@xml/data_extraction_rules">
        <activity android:name=".MainActivity" android:exported="true">
            <intent-filter><action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/></intent-filter>
        </activity>
        <receiver android:name="androidx.profileinstaller.ProfileInstallReceiver"
            android:exported="true" android:permission="android.permission.DUMP"/>
    </application></manifest>''')


class MergedManifestTests(unittest.TestCase):
    def test_expected_debug_baseline(self):
        self.assertEqual(violations(fixture()), [])

    def test_backup_and_permission_regression(self):
        root = fixture()
        root.find("application").set(NS + "allowBackup", "true")
        ET.SubElement(root, "uses-permission", {NS + "name": "android.permission.READ_CONTACTS"})
        self.assertEqual(len(violations(root)), 2)

    def test_unprotected_export(self):
        root = fixture()
        root.find("application/receiver").attrib.pop(NS + "permission")
        self.assertIn("Unexpected exported component", violations(root)[0])

    def test_wrong_package_and_launcher(self):
        root = fixture()
        root.set("package", "wrong")
        root.find("application/activity").set(NS + "exported", "false")
        self.assertEqual(len(violations(root)), 2)

    def test_source_manifest_without_package_rejected(self):
        root = fixture()
        root.attrib.pop("package")
        self.assertTrue(violations(root))
