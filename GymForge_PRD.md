# GymForge — Product Requirements Document

**Version:** 1.0 · **Date:** 17 December 2026 · **Status:** Proposed implementation baseline  
**Companion:** DEVELOPMENT_TRACKER.md · **Platform:** Android-first Flutter application  
**Product promise:** Plan, log and review gym training without a network connection or account.

## 1. Executive brief

GymForge serves adult gym users who want a reliable workout journal, exercise reference, routine planner and progress tracker. The core business is repeat daily use, monetized through optional Play purchases and carefully placed ads. The initial release contains exactly 16 app-owned screens; sheets, tabs, native pickers, purchase dialogs and confirmation dialogs are not additional routes.

### Goals and non-goals

| Goal | MVP criterion |
|---|---|
| Offline utility | Fresh install, onboarding, exercise search, routines, logging, history, analytics, nutrition, reminders and local file backup work in airplane mode; no network requirement or login |
| Reliable logging | Every confirmed set persists immediately; recover a running workout after force-stop; no duplicate completion |
| Useful content | Target 200 verified exercises (minimum 150 approved for release), 15 approved routine templates, accessible descriptions and offline licensed/original illustrations |
| Revenue | Free functionality remains usable with ads unavailable or purchase expired; monthly/yearly subscription and optional non-consumable lifetime purchase |
| Privacy | No account, backend, remote database, telemetry pipeline, health-data transmission or cloud sync; user controls data locally |
| Quality | Pass all release gates in tracker; use real Android testing and test purchases before distribution |

No social feed, AI coach, payment server, external food API, wearable sync, medical diagnosis, automatic dietary prescription, cloud sync, mandatory login, web dashboard, or background tracking. No paid APIs. No additional app-owned routes. Android first; iOS deferred. User-facing scope is adult general fitness, not rehabilitation or clinical care.

### Audience and use cases

- Beginner: select a starter template, learn exercise names and record completed sets.
- Regular lifter: repeat a previous routine, progressively review their own history and see trends.
- Experienced lifter: compose custom routines, record warm-up/working sets and review volume/estimated strength.
- Privacy-minded user: keep body measurements, photos and food logs on one device; export and restore without account.

### Success measures (proposed targets, not market claims)

Local usability study: 90% of 10 representative test users can log a first exercise without guidance; median time from first dashboard to starting a workout under 60 seconds; warmed exercise search under 250 ms p95 on designated mid-range device; zero lost confirmed sets across 30 interrupted sessions. For business validation, inspect aggregate Play Console/AdMob reports after release (store-provided installs, paid conversions, retention proxies and revenue); do not instrument personal health events. Set business targets after beta.

## 2. Scope and product decisions

**P0** = required for release; **P1** = monetization polish or enrichment behind same screen map; no unfinished UI presented as functional. All 16 screens are in scope. The tracker distinguishes code completion, device verification and owner approval. Flutter/Dart with Riverpod, GoRouter, Drift/SQLite, fl_chart, Google Mobile Ads + UMP, in_app_purchase, local notification plugin, platform-backed secure storage and user-mediated file access. Select stable compatible versions at GF-P01; commit lockfile and explain changes; no hard-coded current version assumptions.

Use a provisional app identifier `com.gauravprajapat.gymforge` only for development; owner confirms final unique identifier, app name clearance, supported Android versions, signing and Play Console before publication. Initial device baseline proposed: Android 8+ if plugin support allows, 360–430 dp phone widths; test low/mid tier and latest supported Android. Use current Play-required target SDK and billing library at release. Phone portrait primary; tablet and landscape must remain usable (no clipping).

## 3. Navigation and fixed screen register

Bottom tabs: Home (S04), Workout (S05), Progress (S11), Nutrition (S13), Profile (S16). Keep independent tab stacks, predictable back behavior, and preserve tab scroll/filter states. Hide bottom nav on active workout, onboarding and editors. Surface S08 via Workout and exercise picker; S10 via Home/Progress; S12 via Progress; S14 via Home/Profile; S15 via opt-in upgrade CTA. S07 accessible from persistent resume strip on all main tabs if draft exists. Android back during S07 saves draft and returns to previous route; never silently discards. System dialogs and OS file picker do not count toward 16.

Screen specs use AC (acceptance criterion) IDs for test mapping. Every data screen must distinguish empty, populated, loading (local work only), validation error and recoverable storage error; after error, preserve input and offer retry. No fake sample user logs; example/routine content explicitly marked.

| ID / route | Purpose; layout and entry | Actions / states | Acceptance criteria |
|---|---|---|---|
| S01 /splash | Brand, initialization progress, recovery panel | Open database, migrate, seed; retry or recover from file; onboarding/home/resume decision | AC-S01: fresh offline launch seeds once; existing DB not reset on error; no network gate; migration failure retains last good data |
| S02 /onboarding | Short pages describing tracking/privacy; skip/continue | Continue to setup, skip personalization; no account | AC-S02: skip works offline, buttons visible at large font, onboarding never reappears after completed setup |
| S03 /setup | Optional nickname, adult confirmation, preferred units, experience, workout goal, optional measurements | Save, skip optional inputs; validation inline; adult audience messaging | AC-S03: valid minimal profile creation; cm/kg canonical conversions; no required weight/height, no calorie targets automatically assigned |
| S04 /home | Today's planned session, quick start/resume, week activity, latest PR, water quick-add, links to history/tools | Start chosen routine or blank session, resume, add water, see empty starter CTA | AC-S04: dashboard recalculates after completion/edit; correct day boundaries; no duplicate session on double tap; no ads when active workout exists |
| S05 /workouts | Templates/custom routines tabs, search, scheduled day and start buttons | Filter, view template details in sheet, clone, create/edit/delete routine, start | AC-S05: bundled templates are read-only, copy is editable; deletion cannot remove history; free limit applies to new saves only |
| S06 /routine/:id | Routine name, ordered days, exercise rows, targets and rests | Add via S08 picker, reorder, edit, remove, save/discard | AC-S06: valid routine commits atomically, cancel no change; unique day/order; unsaved change guard and accessible reorder alternative |
| S07 /session/:id | Focused workout, elapsed/rest clock, set rows, previous values, progress footer | Add/remove/reorder exercise, log or undo set, edit set, start/pause/skip rest, pause/resume, finish/cancel | AC-S07: durable draft, 1 active session, timer survives lifecycle, fields validated, completion idempotent, no ads or purchase prompts |
| S08 /exercises | Offline list, search, muscle/equipment/category filters | Open details or pick; empty filter hint, clear; custom exercise sheet | AC-S08: approved seeded content available offline; multi-filter and normalized search; no missing image references; return selected item to caller |
| S09 /exercise/:id | Illustration, instructions, muscle/equipment chips, variation notes and personal history | Add to current routine/session or create user variation; favorites | AC-S09: no external assets; accessible alternative text; history based on exercise ID; master content not overwritten by custom exercise |
| S10 /history | Date range, session cards, calendar tab, details in expandable sheet | View/edit/delete completed session with confirm; repeat routine/session | AC-S10: range/local dates consistent; corrections update metrics, deletion reversible only within confirmation/undo transaction; never deletes source routine |
| S11 /progress | Metric selector, dates, weekly summaries, exercise charts and PRs | Filter, inspect chart points, open body tracker, export premium report | AC-S11: deterministic strength/volume/streak values, empty/sparse series handled, clear units and chart alt summary, premium lock does not conceal basic history |
| S12 /body | Weight/measurement history and local photo timeline tabs | Add/edit/remove measurement or photo; compare selected dates | AC-S12: optional measurements, neutral visuals/no scores; photo stays private, removable, survives restart/backup; cancellation leaves state unchanged |
| S13 /nutrition | Date selector, manual food search/editor, meals, nutrient totals, hydration | Add serving, quick-add water, undo/edit log, optional user-defined targets | AC-S13: grams and serving conversions correct; no automatic calorie deficit or restrictive diet advice; date totals match records; offline empty/free entry available; unknown nutrients not silently zeroed |
| S14 /tools | Utility tabs: rest stopwatch, plate loading, e1RM, BMI, estimated BMR/TDEE | Input and calculate locally; unit selection and assumptions; copy result locally | AC-S14: validators reject invalid units/divisors; estimates clearly labeled with limitations; plate remainder shown; no personalized load prescription, calorie goals, weight-loss directives or unsafe maximum attempts |
| S15 /premium | Benefits, plan cards with Play-sourced prices, restore, manage subscription and terms | Launch Play sheet; pending, purchased, cancelled, unavailable/offline, stale states | AC-S15: only Play-confirmed purchased state grants entitlement; no purchase while unavailable; restore and manage work; clear renewal/period and localized terms |
| S16 /settings | Units, themes, reminders, privacy options, backup/restore, delete data, help, app info | Save preferences, OS notification permission, local export/import, reset, premium link | AC-S16: unit changes preserve underlying values; reminder permissions denied gracefully; backup import validated, reset requires confirmation; privacy options available when required |

### Critical flows

1. Fresh offline install → S01 seed → S02 → S03 optional setup → S04 → S05 pick template or quick start → S07 confirm set → finish → S10/S11 review. No ad or network gate.
2. S05 create → S06 edit days → S08 multi-select exercises → S09 inspect exercise if requested → S06 save → S07 start from immutable session snapshot. Routine changes do not alter past sessions.
3. S07 confirm set → OS kills app during rest → reopen S01 → resume strip/restore S07; recover timing and latest saved state; if clock altered flag and let user reset clock, not fabricate duration.
4. S13 choose date → search food or enter label values → quantity/unit → save → totals immediately refresh; edit/delete recomputes.
5. S12 add photo with OS picker → copy into private directory → record persists; delete removes file through retryable cleanup.
6. S15 online purchase → pending/no grant → purchased confirmation → acknowledgement → cache confirmed observation → ads removed; offline restart retains bounded cached access; restore reconciles on reconnect.
7. S16 export encrypted backup → Android file destination → choose restore file and passphrase → preview counts/version → atomic replace with rollback → restart data providers; purchases reconciled separately.

## 4. Functional requirements and algorithms

### FR-01 Initialization/profile (P0)
Single profile only; optional personal values, units kg/lb and cm/in, appearance, locale/time format. No required DOB or gender; explicitly request adult confirmation for audience selection; do not collect exact DOB. First-run seed within transaction, schema version independent from content version. Error recovery must never auto-drop tables. Profile edits not retroactive. App works without Google account except purchases.

### FR-02 Content/catalog (P0)
Target 200 entries, minimum 150 reviewed unique exercises; muscle groups (primary/secondary), equipment, movement category, difficulty, setup, steps, caution/limitations, accessibility text, local assets. Seed stable IDs; searchable aliases; curated food catalog with licensed source and serving basis; manual food entry if coverage unavailable. Include equipment-free alternatives and at least 15 routine templates covering beginner/full-body, upper-lower, push-pull-legs and equipment constraints. Templates are sample plans, not prescriptions. Avoid claiming workouts are safe for every person; encourage qualified guidance for medical conditions/injury and stop if symptoms occur. Track source/licence/version, attribution, content reviewer and checksum in versioned asset manifest. No scraped proprietary illustrations or third-party video dependencies. Validate links and content offline before inclusion. Catalog updates upsert master rows and archive removed IDs rather than break history.

### FR-03 Routine planner (P0)
Ordered workout days (weekday optional), exercise targets (rep range, number of sets, weight optional, rest seconds), duplicate/edit/reorder. Three active custom routines free; archive beyond-limit routines on downgrade only if user chooses; existing ones remain usable, editable and exportable. Premium removes limit. Template edit clones new custom. Save validates names, nonempty days and at least one exercise per day; each transaction saves parent and children. Repeating a completed session creates new IDs and snapshot targets without copying performed sets as completed.

### FR-04 Workout engine (P0)
Draft persisted, one global active/paused session, state transition active ↔ paused → completed or canceled; completed can be corrected with audited timestamps, not reactivated. Session exercise snapshot copies name, unit/load mode, targets and rest; master ID remains stable. Set types warm-up/working/drop, completed flag, optional duration, distance or load where meaningful. Bodyweight/assisted modes recorded separately; load meaning evidenced by exercise type. Confirmed sets commit immediately; edits are atomic; double taps and duplicate finish guarded by transaction and state precondition. Allow blank session, not completion with no completed sets. Provide recoverable draft if app closes mid-workout. Persist elapsed active time, pause duration, rest deadline and checkpoint; monotonic timer in process plus UTC wall-time fallback across restarts, detect improbable clock changes; never count rest twice. No wake locks by default; optional keep-screen-on only in S07. Local notification for rest completion best-effort, foreground timer authoritative. No exact alarm permission required.

### FR-05 History/progress (P0)
- Workout count: count completed sessions by stored local completion date; include only valid completed sets. Duration = active elapsed seconds (pause excluded). Frequency = distinct dates with completed sessions; streak = consecutive dates with at least one session (ends today or yesterday); explain convention.
- External-load volume = sum(load kg × reps) for completed working/drop sets in the same external-load mode; warm-up separate; bodyweight and assistance not mixed. Display kg·reps or lb·reps with conversion; missing value excluded, not zero.
- PRs per exercise: highest eligible external load for at least one rep; highest single-set volume; best estimated 1RM for eligible sets. Use deterministic tie-break earliest performed time + stable ID. Rebuild after edit/delete, not append-only fabricated records.
- e1RM default Epley estimate weight × (1 + reps/30) for eligible external-load sets with reps 2–10; reps=1 returns observed weight; no assistance/bodyweight or null load; label estimate, not suggested attempt. Do not combine machines with different mechanics if exercise IDs differ.
- Progress charts: per exercise, week/month/user-selected range; same canonical units, no interpolation of missing observations, maintain readable summary for screen readers. Basic analytics free; premium multi-range comparisons and detailed filter/reporting.
- Session snapshot retains name even if catalog archived. Use local date captured with UTC timestamp and offset; never shift historical day if timezone changes.

### FR-06 Body tracker (P0)
Optional weight and circumferences, notes, recorded date, local photos. No progress-score, ideal shape, dieting prompt, face recognition or before/after auto-post. Private directories, random filenames, strip EXIF (including location) when feasible; app never uploads. JPEG/WebP normalized and thumbnail cached; file size cap proposed 10 MB input/2 MB processed, graceful failure. No broad storage permissions. OS picker only. Store measured value canonical; display precision appropriate to unit. Support deletion and backups, including optional photo exclusion.

### FR-07 Nutrition/hydration (P0)
Journal only: local food reference data per 100 g; portion conversion grams = quantity × grams per portion; nullable macro fields for unknown; show partial totals with explanation; no inferred values without verified source. Snapshot food name, quantity, nutrient amounts and basis at logging time so later catalog edit does not change history. Daily kcal/protein/carbs/fat totals use known fields, avoid inaccurate automatic recalculation from macros. User can log manually without catalog; user-defined optional targets are neutral and not recommendations; do not encourage low intake, rapid weight loss, compensatory exercise, or personalized deficit. No automatic meal plans, calorie targets, restriction coaching or food moralizing. Water in mL and optional user-set reminder; no universal mandatory quota; edit/undo quick additions. Track local date and meals; no dietary or medical claims.

### FR-08 Utilities (P0)
Offline rest stopwatch, plate calculator (bar mass + available plate denominations and counts; symmetrical loading; report unattainable remainder), eligible e1RM estimate, BMI (kg/m²) numeric estimate for adults with limitations, optional adult BMR/TDEE estimates only with required inputs and documented method. Defer BMR/TDEE if safety review cannot approve neutral non-prescriptive presentation; calculator cannot generate intake goals, calorie deficits or dietary advice. No medical interpretation, treatment or maximum lift instructions. All formula methods, validity ranges, input units, rounding and edge cases documented and independently tested before release.

### FR-09 Reminders/settings (P0)
Light/dark/system theme, units, preferences, optional schedule reminder and rest notification. Explicit notification permission with graceful denial, timezone/DST rescheduling, no exact alarm or persistent background tracking. Settings not sent externally. Clear local user data confirmation identifies irreversible effect, keeps bundled seed data, disposes private files, and does not cancel Play purchase; show Manage subscription action separately.

### FR-10 Backup/export (P0)
Free user-initiated encrypted backup/restore through Android document picker; no server, no automatic cloud upload. Use authenticated encryption (AES-256-GCM through maintained library), random per-file salt and nonce, versioned header, password-derived key with documented reviewed KDF parameters (Argon2id if supported; otherwise PBKDF2-HMAC-SHA256 with calibrated cost); no homegrown crypto, no stored passphrase, no secret logs. Include schema/content version, manifest checksums, logical user data + optional photos; exclude entitlement/ads cache and device keys. Wrong password/tamper/version mismatch, path traversal, duplicate IDs, oversized/archive expansion and malformed rows fail before writes. Stage in temp, validate relational integrity, checkpoint previous DB, atomically switch data and photo directory with crash recovery journal. Restore replaces rather than merges; preview counts and confirm. Keep rollback until integrity check and reopen succeeds. CSV/PDF premium reports via share/saved destination, no invisible upload; CSV formula injection sanitize; local images included only on explicit choice.

### FR-11 Monetization (P0; rollout gated)

Free: unlimited workout logging and history, catalog, starter plans, three custom routines, basic charts, body tracker, food/water logging, basic tools and backup/restore. Premium: unlimited custom routines, advanced analytics/filtering, detailed reports, premium styling, ad-free. User data remains accessible after downgrade. Provisional launch pricing India ₹99/month, ₹599/year, ₹1,499 one-time (owner validation required; UI never hard-codes price). Products proposed `gymforge_pro_monthly`, `gymforge_pro_yearly`, `gymforge_pro_lifetime`; finalize Play product/base-plan mapping. Lifetime is non-consumable, not subscription; do not offer if owner chooses subscription-only. Purchase terms from current Play product details including renewal, period, taxes display and cancellation/management. Never force purchase.

**Billing without backend (explicit trade-off):** purchase stream subscribed before UI; query products and owned purchases on launch/resume/reconnect/restore, handle pending/canceled/error/already-owned/unavailable. Only purchased state for expected package/product with available client validation may grant, complete/acknowledge initial purchase promptly and retry idempotently when required. No secret/service account in app. Cache last positive store observation in protected storage; DB stores display cache only, not trust authority. Proposed offline grace 7 days since last successful observation; never extend offline by clock rollback (detect elapsed/UTC inconsistency conservatively, require refresh). Successful authoritative owned-purchase query lacking entitlement revokes cache; query failure does not misclassify as refund; after grace present free mode with reconnect CTA. An active workout never interrupted by entitlement refresh. Restore purchases independent of backup. No claims of secure server-side verification, real-time refund detection, exact expiry or cross-device sync: client-only is weaker against tampering and delayed lifecycle updates; owner must explicitly accept before monetized release. No network requests other than permitted SDKs and deliberate OS links. Use license testers and internal track with owner permission.

**AdMob:** solely free tier and consent-permitted. UMP refresh each launch, present required forms outside workout, check canRequestAds before requests, privacy options S16 only when required; no health/food/body/exercise history in ad requests or segments. Treat unavailable SDK/consent/network/no fill as no ads. Native on Home and Exercise Library, adaptive banner History, one interstitial opportunity after user exits completion summary at natural transition (at least 3 completed sessions since last interstitial, at least 24h cooldown, maximum 1/day; never on startup/back/restore/finish tap or during active/paused session). Optional rewarded ad only if explicitly initiated for temporary report preview; reward only provider callback, no recurring grants, never core gating. No ads in premium, onboarding, tools, profile setup, backup or active draft. On entitlement/consent change dispose loaded ads, recheck before show, guard concurrent callbacks. No app-open ads. Test ad IDs/debug UMP only in debug/test builds; production release gate validates actual owner-provided configuration and removes debug overrides; fail closed if missing. Do not use user fitness/nutrition data for targeting; audit SDK behavior and policies before enabling.

## 5. Technical architecture

Feature-first modular Flutter: `lib/app/` (router/theme/bootstrap), `core/{database,storage,clock,units,privacy,errors}`, `features/{onboarding,home,catalog,routines,workout,history,progress,body,nutrition,tools,premium,settings}/`, `services/{content,backup,notifications,ads,billing}/`. Each feature presentation/application/domain/data, pure Dart calculations, typed repositories, Drift DAOs, dependency injection via Riverpod. UI never talks to raw SQL or SDK directly. Ad/Billing/notifications behind interfaces and test fakes, no mock-only production path. SQLite writes serialized; transaction boundaries on destructive operations or multi-row mutation; isolates for heavy seed/export/report calculations. Clock and date-boundary abstractions injectable. Release app has no server URLs, auth endpoints, analytics SDK or cloud DB. Use network only for explicit store/ads/consent services. Local logs redacted, rotation/size limit; no photos, purchase tokens, body/food data in logs.

Storage: canonical kg/cm/g/mL numeric, UTC milliseconds; local date ISO YYYY-MM-DD and timezone offset captured at event; UUIDs for user data, deterministic namespaced IDs for seed; soft-archive catalog/routines, actual delete user logs with explicit confirmation. Nullable unknown values; not silently default to 0. Enable foreign_keys per connection, WAL where supported, busy timeout; use parameterized queries, index hot paths, FTS or normalized indexed search after benchmark. Drift schema version 1, forward-only explicit migrations and backup; content seed independent version. Private sandbox plus optional device-backed encryption strategy for sensitive DB/files: OS sandbox/device encryption baseline, authenticated backup mandatory, optional SQLCipher only after compatibility/performance validation. Do not claim full at-rest encryption without verification. Disable automatic Android backup/data extraction for sensitive app data unless reviewed opt-in; no export of secrets. Photos use private app paths, never external path refs; cleanup unreferenced files on boot once safe.

### 5.1 Logical SQLite schema (reference DDL)

Reference schema below is executable SQLite, to be implemented as Drift tables/migrations; IDs, CHECK constraints, FK behaviors and indexes are contractual. Repository applies additional cross-row/state invariants. Catalog and user data share local DB; seed fields use stable IDs. `created_at`, `updated_at` are UTC ms; positive bounds and supported enums validated at domain layer; date syntax validated using parsers. DB migrations must preserve historical snapshots.

```sql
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
CREATE TABLE app_settings(key TEXT PRIMARY KEY, value_json TEXT NOT NULL, updated_at INTEGER NOT NULL);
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
```

### 5.2 Persistence invariants

- One live session enforced by index and transactional start; changing session/routine order uses temporary positions to avoid UNIQUE collisions. Completed session local_date/offset represent completion day; draft date represents start day until finalization.
- Completion requires at least one completed valid set and ended_at >= started_at. Per-mode required metrics, finite numbers, bounds, rep range, set order and UTC/local date formats validated in domain. Any failure rolls back.
- PR rows are derived cache, rebuilt transactionally on correction/deletion; history is source of truth. No cross-profile data because singleton; reset removes all user data and reseeds.
- Master exercise archived (not deleted if referenced); routine delete cascades days/items only, nulls historical source pointer. User-defined master food edits never rewrite logs.
- `app_settings` keys versioned (units, appearance, onboarding, notification preferences, ad cap counters); typed decoder validates corrupt values. Entitlement trust lives in protected platform storage, not backup/DB; ensure ad counters can't accidentally reset on ordinary navigation.
- Photo paths are relative, normalized, within private directory; use temp + atomic rename and reconciliation so DB and file cleanup remain recoverable. Never reference outside root.
- Backup format version independent from schema; restore validates FK integrity, minimum app version, IDs, checksums and assets; do not deserialize arbitrary executable code.

## 6. UI system and accessibility

Premium visual direction: deep charcoal #101214, graphite #1C2025, electric lime #B6F500 accent (dark text on lime); system light theme with tested contrast. Typeface Inter or Manrope if licensed and bundled, otherwise system. 4/8 dp spacing, 16–24 dp screen margins, 48 dp minimum interactive hit targets, visible focus, labelled icons. Use color plus shape/text for state. Active workout: numbers legible at arm's length, large confirm buttons, numeric keyboard, unit suffix, keyboard-safe fixed action area, no scroll trap. Chart axes and legends visible, screen reader text summaries. Support 200% text scale, TalkBack, reduced motion, system back and English initially; architecture for i18n. No decorative gradients that reduce readability, no false buttons, no black-on-black/white-on-white. Tests at 360/393/430/600 dp and landscape. Empty states use one action. Use dialogs for destructive confirmation and clear error recovery. No fake charts or populated metrics before user data.

## 7. Security, privacy and distribution

- Threat model: local theft, malicious backups, tampered client, photo leakage, SDK data exposure, corrupt storage. Sandboxed storage, OS protections, authenticated encrypted backup, no secrets in source, minimal permission set, redact logs, user-mediated share.
- Android permissions: INTERNET/ACCESS_NETWORK_STATE for ad/store SDK as needed; POST_NOTIFICATIONS requested contextually when relevant; inspect merged manifest including SDK advertising ID declarations. No broad storage, location, contacts, camera, microphone, health connector or exact alarm permission. Gallery through system picker. Review any library-added permissions.
- Privacy policy must accurately explain local fitness records, ads/consent/purchase SDK data and how to delete/export. No general analytics or personalized ads based on health data. Review actual SDK collection and Data safety declarations, health apps declaration, content rating, target audience, ads declaration, purchase terms and current Play policies. Seek policy/legal review where needed; app is general wellness, not medical advice.
- No login; no account deletion flow needed, but provide clear local wipe and independent Play subscription management. Uninstall may delete local data; explain backup. Avoid advertising content inappropriate for target audience.
- Signing via owner-kept upload key; do not commit passwords, keystore, purchase credentials or real account artifacts. Use ignored key.properties/env. Draft store listing and screenshots from real working build, only licensed assets; owner provides privacy URL/support email. No deployment, public release, CI or Play upload without explicit authorization.

## 8. Verification and acceptance

### Testing matrix
| ID | Area | Acceptance |
|---|---|---|
| T01 | Startup/seed | Fresh airplane-mode launch, repeated seed no duplicates, corrupted DB recovery and migration fixture preserve rows |
| T02 | Routes/UI | All S01–S16 reachable as intended; back, tab preservation, large text, TalkBack, keyboard, orientation; no additional app screen |
| T03 | CRUD/transactions | Routine nested edits rollback; catalog archive preserves history; one live session enforced; duplicate clicks cannot duplicate writes |
| T04 | Workout lifecycle | 30 force-stop/background/reboot/clock-change sessions; confirmed data survives; pause/rest/finish accurate, no duplicate completion |
| T05 | Math | Unit round trips, volume, streak, e1RM eligibility/ties, plate remainder, charts sparse/missing, edits/delete recalculate; independent fixtures |
| T06 | Nutrition/body | Snapshot and serving conversions, nullable nutrient totals, timezones/DST, photo cancel/import/delete, no unsafe dieting outputs |
| T07 | Backup/restore | Wrong password, tamper, interrupted restore, older version, missing photo, malformed path and expansion bomb; successful round trip with no entitlement |
| T08 | Ads | Offline/no fill/denied consent, test ads, duplicate callbacks, cap boundaries, premium suppression, no workout interruption |
| T09 | Billing | Play license testers: pending, cancel, acknowledge/retry, restore, renew/cancel/expiry reconciliation, offline cache and clock rollback; no entitlement from backup |
| T10 | Performance | Baseline release build on mid-range phone: warmed UI/search p95 <250 ms, first install usable <5 s excluding OS dialogs, no ANR/crash, scroll and long history smooth; record measured data |
| T11 | Permissions/privacy | Merged manifest, backup exclusion, network audit/no health payload, no logs with sensitive data, remove debug flags, verify privacy links |
| T12 | Release | flutter analyze clean, all tests pass, signed release AAB + test APK, ABI/install/run smoke, Play prelaunch review when authorized, policy checklist |
| T13 | Stress | 10k sessions/100k sets, 10k food logs, 100 photo entries; pagination/index query plan, export and import within reasonable measured memory bounds |

Tests: pure unit for algorithms/state transitions; Drift in-memory + real-file migration tests; widget/navigation/golden tests; Android integration tests with real device and fake or test SDKs; randomized property tests for unit conversions, durations and data invariants. Synthetic fixtures only. Log actual command, exit status, device/OS/version and artifact checksum. Do not mark test passed on static review alone.

### Release gates
G0: Owner approves app scope, branding/package, adult audience, proposed pricing, content and offline entitlement risk.
G1: Foundation verified on Android, DB migrations and fresh offline seed pass.
G2: Complete functional loop and all 16 screen ACs pass; content licenses and review evidence exist.
G3: Offline recovery, backup/security, nutrition safety, privacy and accessibility pass; no P0/P1 defect or crash.
G4: AdMob test consent/no-fill and Play license purchase/restore lifecycle verified; ads/purchases can be disabled without blocking workouts; owner signs off backendless limitations.
G5: Release candidate builds and checks pass, real device evidence, policy documents and store materials ready; no release without affirmative owner authorization.

## 9. Owner decisions and implementation guardrails

Pending: final name/package, min SDK/device baseline, product IDs & pricing, available content sources/licensing/reviewer, owner signing and console accounts, privacy policy URL/support, grace window approval, whether optional lifetime/rewarded report preview/BMR/TDEE ship, distribution region. Proposed defaults should be configurable without a backend via build-time configuration. Do not invent data or use mock purchases in production. Work in feature branches; keep tracker updated with commits/evidence; independent tasks may proceed only after contract dependencies. No CI, deploy or publication unless explicitly approved. Any scope addition must replace or fit within the existing 16 screens and be recorded.

## 10. Official implementation references

Verify again at implementation and release; policies evolve. These references support SDK integration decisions, not medical or exercise content approval.
- Google Play Billing integration: https://developer.android.com/google/play/billing/integrate
- Backend recommendation / fraud limitations: https://developer.android.com/google/play/billing/backend
- UMP consent for Flutter: https://developers.google.com/admob/flutter/privacy
- Flutter interstitial ad integration/test mode: https://developers.google.com/admob/flutter/interstitial
- Play Console policy center (review relevant target SDK, billing, health claims, health apps and data safety requirements): https://support.google.com/googleplay/android-developer/
