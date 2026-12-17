"""Host checks for the offline draft content and its source/asset manifest."""
import hashlib
import json
from pathlib import Path
import re
import unittest

ROOT = Path(__file__).resolve().parents[1]
CAT = ROOT / "assets/catalog"
MANIFEST = CAT / "exercise_manifest.json"


class ExerciseCatalogTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.manifest = json.loads(MANIFEST.read_text())
        cls.rows = cls.manifest["exercises"]
        cls.taxonomy = json.loads((CAT / "taxonomy.json").read_text())

    def test_draft_count_stable_ids_and_names(self):
        self.assertGreaterEqual(len(self.rows), 150)
        self.assertLessEqual(len(self.rows), 200)
        self.assertEqual(len({r["id"] for r in self.rows}), len(self.rows))
        self.assertEqual(len({r["name"].casefold().strip() for r in self.rows}), len(self.rows))
        self.assertEqual(self.manifest["review_status"], "draft_pending_independent_review")
        for row in self.rows:
            self.assertRegex(row["id"], r"^exercise_[a-z0-9_]+$")
            for key in ("name", "instructions", "cautions", "source_ref", "asset_alt"):
                self.assertTrue(row[key].strip(), (row["id"], key))
            self.assertIn("review pending", row["source_ref"])
            self.assertIn(row["load_mode"], {"external","bodyweight","assisted","timed","distance"})
            self.assertIn(row["category"], {"strength","mobility","cardio"})
            self.assertIn(row["difficulty"], {"beginner","intermediate","advanced"})
            self.assertTrue(all(isinstance(a,str) and a.strip() for a in row["aliases"]))

    def test_taxonomy_and_unique_roles(self):
        muscles = {r["id"] for r in self.taxonomy["muscles"]}
        equipment = {r["id"] for r in self.taxonomy["equipment"]}
        for row in self.rows:
            self.assertIn(row["equipment"], equipment)
            ids = row["primary"] + row["secondary"]
            self.assertTrue(row["primary"])
            self.assertEqual(len(set(ids)),len(ids),row["id"])
            self.assertTrue(set(ids) <= muscles,row["id"])

    def test_artwork_checksums_and_no_remote_paths(self):
        known = set()
        for asset in self.manifest["illustrations"]:
            path = asset["path"]
            self.assertTrue(re.fullmatch(r"assets/catalog/illustrations/[a-z_]+\.png",path))
            self.assertNotIn(path, known)
            known.add(path)
            data = (ROOT/path).read_bytes()
            self.assertTrue(data.startswith(b"\x89PNG\r\n\x1a\n"))
            self.assertEqual(len(data), asset["bytes"])
            self.assertEqual(hashlib.sha256(data).hexdigest(), asset["sha256"])
        self.assertEqual(len(known), 5)
        self.assertEqual({r["asset_path"] for r in self.rows}, known)

    def test_source_shards_match_bundled_data(self):
        source = {}
        for part in ("upper","lower","core"):
            for row in json.loads((CAT/f"exercises_{part}.json").read_text()):
                self.assertNotIn(row["id"],source)
                source[row["id"]] = row
        self.assertEqual(set(source), {r["id"] for r in self.rows})
        for row in self.rows:
            original = source[row["id"]]
            self.assertEqual({k:row[k] for k in original},original)
