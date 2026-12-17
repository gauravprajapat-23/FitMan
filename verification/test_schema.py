import pathlib
import sqlite3
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[1]

class SchemaTests(unittest.TestCase):
    def setUp(self):
        self.db = sqlite3.connect(":memory:")
        self.db.executescript((ROOT / "docs/schema_v1.sql").read_text())
    def tearDown(self):
        self.db.close()
    def test_table_count_integrity(self):
        self.assertEqual(self.db.execute("SELECT count(*) FROM sqlite_master WHERE type='table'").fetchone()[0], 24)
        self.assertEqual(self.db.execute("PRAGMA integrity_check").fetchone()[0], "ok")
        self.assertEqual(self.db.execute("PRAGMA foreign_key_check").fetchall(), [])
    def test_single_live_session(self):
        sql = "INSERT INTO workout_sessions(id,title_snapshot,status,started_at,local_date,offset_minutes,checkpoint_at,updated_at) VALUES (?,?,?,?,?,?,?,?)"
        self.db.execute(sql, ("a","Test","active",1,"2026-12-17",0,1,1))
        with self.assertRaises(sqlite3.IntegrityError):
            self.db.execute(sql, ("b","Test","paused",1,"2026-12-17",0,1,1))
        self.db.execute("UPDATE workout_sessions SET status='completed', ended_at=2 WHERE id='a'")
        self.db.execute(sql, ("b","Test","paused",3,"2026-12-17",0,3,3))
    def test_fk_and_rollback(self):
        with self.assertRaises(sqlite3.IntegrityError):
            with self.db:
                self.db.execute("INSERT INTO muscle_groups VALUES ('m','Chest')")
                self.db.execute("INSERT INTO exercise_muscles VALUES ('missing','m','primary')")
        self.assertEqual(self.db.execute("SELECT count(*) FROM muscle_groups").fetchone()[0], 0)
    def test_bad_measurement(self):
        with self.assertRaises(sqlite3.IntegrityError):
            self.db.execute("INSERT INTO body_measurements(id,measured_at,local_date,offset_minutes,weight_kg,updated_at) VALUES ('x',1,'2026-12-17',0,-1,1)")
    def test_goal_uniqueness(self):
        sql = "INSERT INTO fitness_goals VALUES (?,?,?,?,?,?,?)"
        self.db.execute(sql, ('a','water',100,'mL',1,1,1))
        with self.assertRaises(sqlite3.IntegrityError):
            self.db.execute(sql, ('b','water',100,'mL',1,1,1))
    def test_drift_schema_matches_reference(self):
        source = (ROOT / "docs/schema_v1.sql").read_text().splitlines()
        expected = [line for line in source if not line.startswith(("PRAGMA foreign_keys", "CREATE UNIQUE INDEX one_live_session", "CREATE UNIQUE INDEX goal_one_active"))]
        actual = (ROOT / "lib/core/database/schema.drift").read_text().splitlines()
        self.assertEqual(actual, expected)

if __name__ == "__main__":
    unittest.main()
