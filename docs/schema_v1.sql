PRAGMA foreign_keys = ON;
CREATE TABLE user_profiles (
 id INTEGER PRIMARY KEY CHECK(id=1), nickname TEXT,
 adult_confirmed INTEGER NOT NULL DEFAULT 0 CHECK(adult_confirmed IN (0,1)),
 experience TEXT CHECK(experience IN ('beginner','intermediate','advanced')),
 goal TEXT, created_at INTEGER NOT NULL, updated_at INTEGER NOT NULL
);
CREATE TABLE muscle_groups(id TEXT PRIMARY KEY, name TEXT NOT NULL UNIQUE);
CREATE TABLE equipment(id TEXT PRIMARY KEY, name TEXT NOT NULL UNIQUE);
CREATE TABLE exercises(
 id TEXT PRIMARY KEY, name TEXT NOT NULL, search_text TEXT NOT NULL,
 equipment_id TEXT REFERENCES equipment(id) ON DELETE RESTRICT,
 category TEXT NOT NULL, difficulty TEXT, load_mode TEXT NOT NULL CHECK(load_mode IN ('external','bodyweight','assisted','timed','distance')),
 instructions TEXT NOT NULL, cautions TEXT, asset_path TEXT, asset_alt TEXT,
 source_ref TEXT, content_version INTEGER NOT NULL DEFAULT 1,
 is_custom INTEGER NOT NULL DEFAULT 0 CHECK(is_custom IN (0,1)),
 is_archived INTEGER NOT NULL DEFAULT 0 CHECK(is_archived IN (0,1)), updated_at INTEGER NOT NULL
);
CREATE TABLE exercise_muscles(
 exercise_id TEXT NOT NULL REFERENCES exercises(id) ON DELETE CASCADE,
 muscle_id TEXT NOT NULL REFERENCES muscle_groups(id) ON DELETE RESTRICT,
 role TEXT NOT NULL CHECK(role IN ('primary','secondary')),
 PRIMARY KEY(exercise_id,muscle_id)
);
CREATE TABLE exercise_favorites(exercise_id TEXT PRIMARY KEY REFERENCES exercises(id) ON DELETE CASCADE, created_at INTEGER NOT NULL);
CREATE TABLE workout_plans(
 id TEXT PRIMARY KEY, name TEXT NOT NULL, description TEXT,
 is_template INTEGER NOT NULL CHECK(is_template IN(0,1)), archived INTEGER NOT NULL DEFAULT 0 CHECK(archived IN(0,1)),
 created_at INTEGER NOT NULL, updated_at INTEGER NOT NULL
);
CREATE TABLE workout_plan_days(
 id TEXT PRIMARY KEY, plan_id TEXT NOT NULL REFERENCES workout_plans(id) ON DELETE CASCADE,
 title TEXT NOT NULL, position INTEGER NOT NULL CHECK(position>=0), weekday INTEGER CHECK(weekday BETWEEN 1 AND 7), UNIQUE(plan_id,position)
);
CREATE TABLE workout_plan_exercises(
 id TEXT PRIMARY KEY, day_id TEXT NOT NULL REFERENCES workout_plan_days(id) ON DELETE CASCADE,
 exercise_id TEXT NOT NULL REFERENCES exercises(id) ON DELETE RESTRICT, position INTEGER NOT NULL CHECK(position>=0),
 target_sets INTEGER NOT NULL CHECK(target_sets>0), reps_min INTEGER CHECK(reps_min>0), reps_max INTEGER CHECK(reps_max>=reps_min),
 target_weight_kg REAL CHECK(target_weight_kg>=0), rest_seconds INTEGER NOT NULL CHECK(rest_seconds>=0),
 note TEXT, UNIQUE(day_id,position)
);
CREATE TABLE workout_sessions(
 id TEXT PRIMARY KEY, source_day_id TEXT REFERENCES workout_plan_days(id) ON DELETE SET NULL,
 title_snapshot TEXT NOT NULL, status TEXT NOT NULL CHECK(status IN ('active','paused','completed','canceled')),
 started_at INTEGER NOT NULL, ended_at INTEGER, local_date TEXT NOT NULL, offset_minutes INTEGER NOT NULL,
 elapsed_seconds INTEGER NOT NULL DEFAULT 0 CHECK(elapsed_seconds>=0),
 checkpoint_at INTEGER NOT NULL, rest_deadline_at INTEGER, notes TEXT, updated_at INTEGER NOT NULL,
 CHECK((status IN ('active','paused') AND ended_at IS NULL) OR (status IN ('completed','canceled') AND ended_at IS NOT NULL))
);
CREATE UNIQUE INDEX one_live_session ON workout_sessions((1)) WHERE status IN ('active','paused');
CREATE TABLE session_exercises(
 id TEXT PRIMARY KEY, session_id TEXT NOT NULL REFERENCES workout_sessions(id) ON DELETE CASCADE,
 exercise_id TEXT NOT NULL REFERENCES exercises(id) ON DELETE RESTRICT,
 name_snapshot TEXT NOT NULL, load_mode_snapshot TEXT NOT NULL CHECK(load_mode_snapshot IN ('external','bodyweight','assisted','timed','distance')),
 position INTEGER NOT NULL CHECK(position>=0), targets_json TEXT NOT NULL, notes TEXT, UNIQUE(session_id,position)
);
CREATE TABLE workout_sets(
 id TEXT PRIMARY KEY, session_exercise_id TEXT NOT NULL REFERENCES session_exercises(id) ON DELETE CASCADE,
 position INTEGER NOT NULL CHECK(position>=0),
 set_type TEXT NOT NULL CHECK(set_type IN ('warmup','working','drop')),
 weight_kg REAL CHECK(weight_kg>=0), reps INTEGER CHECK(reps>0), duration_seconds INTEGER CHECK(duration_seconds>=0),
 distance_m REAL CHECK(distance_m>=0), completed INTEGER NOT NULL DEFAULT 0 CHECK(completed IN(0,1)),
 performed_at INTEGER, updated_at INTEGER NOT NULL, UNIQUE(session_exercise_id,position),
 CHECK(completed=0 OR performed_at IS NOT NULL)
);
CREATE TABLE personal_records(
 exercise_id TEXT NOT NULL REFERENCES exercises(id) ON DELETE CASCADE,
 metric TEXT NOT NULL CHECK(metric IN ('load','volume','e1rm')),
 set_id TEXT NOT NULL REFERENCES workout_sets(id) ON DELETE CASCADE,
 value REAL NOT NULL CHECK(value>=0), recorded_at INTEGER NOT NULL, PRIMARY KEY(exercise_id,metric)
);
CREATE TABLE body_measurements(
 id TEXT PRIMARY KEY, measured_at INTEGER NOT NULL, local_date TEXT NOT NULL, offset_minutes INTEGER NOT NULL,
 weight_kg REAL CHECK(weight_kg>0), waist_cm REAL CHECK(waist_cm>0), chest_cm REAL CHECK(chest_cm>0),
 hips_cm REAL CHECK(hips_cm>0), arm_cm REAL CHECK(arm_cm>0), thigh_cm REAL CHECK(thigh_cm>0),
 note TEXT, updated_at INTEGER NOT NULL,
 CHECK(weight_kg IS NOT NULL OR waist_cm IS NOT NULL OR chest_cm IS NOT NULL OR hips_cm IS NOT NULL OR arm_cm IS NOT NULL OR thigh_cm IS NOT NULL)
);
CREATE TABLE progress_photos(
 id TEXT PRIMARY KEY, taken_at INTEGER NOT NULL, local_date TEXT NOT NULL, offset_minutes INTEGER NOT NULL,
 private_rel_path TEXT NOT NULL UNIQUE, thumbnail_rel_path TEXT, byte_size INTEGER NOT NULL CHECK(byte_size>0),
 sha256 TEXT NOT NULL, note TEXT
);
CREATE TABLE food_master(
 id TEXT PRIMARY KEY, name TEXT NOT NULL, search_text TEXT NOT NULL, serving_grams REAL CHECK(serving_grams>0),
 kcal_100g REAL CHECK(kcal_100g>=0), protein_100g REAL CHECK(protein_100g>=0),
 carbs_100g REAL CHECK(carbs_100g>=0), fat_100g REAL CHECK(fat_100g>=0),
 source_ref TEXT, is_custom INTEGER NOT NULL CHECK(is_custom IN(0,1)), archived INTEGER NOT NULL DEFAULT 0 CHECK(archived IN(0,1)),
 updated_at INTEGER NOT NULL
);
CREATE TABLE food_logs(
 id TEXT PRIMARY KEY, food_id TEXT REFERENCES food_master(id) ON DELETE SET NULL,
 name_snapshot TEXT NOT NULL, logged_at INTEGER NOT NULL, local_date TEXT NOT NULL, offset_minutes INTEGER NOT NULL,
 meal TEXT NOT NULL CHECK(meal IN ('breakfast','lunch','dinner','snack','other')),
 grams REAL NOT NULL CHECK(grams>0), kcal REAL CHECK(kcal>=0), protein_g REAL CHECK(protein_g>=0),
 carbs_g REAL CHECK(carbs_g>=0), fat_g REAL CHECK(fat_g>=0), updated_at INTEGER NOT NULL
);
CREATE TABLE water_logs(
 id TEXT PRIMARY KEY, logged_at INTEGER NOT NULL, local_date TEXT NOT NULL, offset_minutes INTEGER NOT NULL,
 volume_ml INTEGER NOT NULL CHECK(volume_ml>0), updated_at INTEGER NOT NULL
);
CREATE TABLE fitness_goals(
 id TEXT PRIMARY KEY, metric TEXT NOT NULL, value REAL NOT NULL CHECK(value>=0), unit TEXT NOT NULL,
 user_defined INTEGER NOT NULL CHECK(user_defined=1), active INTEGER NOT NULL CHECK(active IN(0,1)), updated_at INTEGER NOT NULL
);
CREATE UNIQUE INDEX goal_one_active ON fitness_goals(metric) WHERE active=1;
CREATE TABLE reminders(
 id TEXT PRIMARY KEY, kind TEXT NOT NULL CHECK(kind IN ('workout','hydration')),
 hour INTEGER NOT NULL CHECK(hour BETWEEN 0 AND 23), minute INTEGER NOT NULL CHECK(minute BETWEEN 0 AND 59),
 weekdays_mask INTEGER NOT NULL CHECK(weekdays_mask BETWEEN 1 AND 127), enabled INTEGER NOT NULL CHECK(enabled IN(0,1)),
 updated_at INTEGER NOT NULL
);
CREATE TABLE app_settings("key" TEXT PRIMARY KEY, value_json TEXT NOT NULL, updated_at INTEGER NOT NULL);
CREATE TABLE purchase_entitlements(
 product_id TEXT PRIMARY KEY, display_state TEXT NOT NULL CHECK(display_state IN ('unknown','pending','observed','stale','inactive')),
 last_observed_at INTEGER, updated_at INTEGER NOT NULL
);
CREATE TABLE backup_history(id TEXT PRIMARY KEY, operation TEXT NOT NULL CHECK(operation IN ('export','restore')),
 status TEXT NOT NULL CHECK(status IN ('success','failed')), created_at INTEGER NOT NULL, format_version INTEGER NOT NULL);
CREATE TABLE seed_metadata(content_key TEXT PRIMARY KEY, version INTEGER NOT NULL, checksum TEXT NOT NULL, applied_at INTEGER NOT NULL);
CREATE INDEX exercise_search ON exercises(search_text);
CREATE INDEX exercise_muscle_lookup ON exercise_muscles(muscle_id,exercise_id);
CREATE INDEX exercise_equipment_lookup ON exercises(equipment_id,is_archived);
CREATE INDEX session_date ON workout_sessions(status,local_date);
CREATE INDEX session_exercise_lookup ON session_exercises(exercise_id,session_id);
CREATE INDEX set_performed ON workout_sets(completed,performed_at);
CREATE INDEX body_date ON body_measurements(local_date);
CREATE INDEX photo_date ON progress_photos(local_date);
CREATE INDEX food_search ON food_master(search_text);
CREATE INDEX food_log_date ON food_logs(local_date,meal);
CREATE INDEX water_log_date ON water_logs(local_date);
