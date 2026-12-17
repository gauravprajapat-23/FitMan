import pathlib
import unittest
import xml.etree.ElementTree as ET
import zipfile

ROOT = pathlib.Path(__file__).resolve().parents[1]
ANDROID = ROOT / "android"
NS = "{http://schemas.android.com/apk/res/android}"

class AndroidScaffoldTests(unittest.TestCase):
    def test_manifest_privacy(self):
        manifest = ET.parse(ANDROID / "app/src/main/AndroidManifest.xml").getroot()
        app = manifest.find("application")
        self.assertEqual(app.get(NS + "allowBackup"), "false")
        self.assertEqual(app.get(NS + "fullBackupContent"), "false")
        self.assertEqual(app.get(NS + "dataExtractionRules"), "@xml/data_extraction_rules")
        self.assertEqual(app.get(NS + "label"), "FitMan")
        self.assertEqual(manifest.findall("uses-permission"), [])
        rules = ET.parse(ANDROID / "app/src/main/res/xml/data_extraction_rules.xml").getroot()
        for node in ["cloud-backup", "device-transfer"]:
            self.assertEqual({x.get("domain") for x in rules.find(node).findall("exclude")},
                             {"root", "file", "database", "sharedpref", "external"})
    def test_provisional_id_and_no_debug_release_signing(self):
        build = (ANDROID / "app/build.gradle.kts").read_text()
        self.assertIn('applicationId = "com.gauravprajapat.fitman"', build)
        self.assertNotIn('signingConfigs.getByName("debug")', build)
        self.assertIn("package com.gauravprajapat.fitman",
            (ANDROID / "app/src/main/kotlin/com/gauravprajapat/fitman/MainActivity.kt").read_text())
    def test_wrapper_archive(self):
        with zipfile.ZipFile(ANDROID / "gradle/wrapper/gradle-wrapper.jar") as archive:
            self.assertIsNone(archive.testzip())
            self.assertIn("org/gradle/wrapper/GradleWrapperMain.class", archive.namelist())
        self.assertIn("gradle-9.5.0-all.zip",
            (ANDROID / "gradle/wrapper/gradle-wrapper.properties").read_text())

if __name__ == "__main__":
    unittest.main()
