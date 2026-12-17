# GymForge — Development Tracker

**Version:** 1.0 · **Date:** 18 December 2026 · **Source of truth:** GymForge_PRD.md  
**State:** GF-P03 exercise library implemented and host-verified (24 Flutter + 18 Python tests; clean analysis). 150 original draft exercises; independent content review and exercise-specific movement illustrations remain pending. Android builds/native verification remain deferred by owner; see docs/verification/GF-P03.md.  
**Scope lock:** Exactly 16 app-owned screens S01–S16; Android-first Flutter; SQLite/Drift; no backend, online database, login or paid API. Ads and Play Billing are optional network-dependent services.

## 1. Operating rules

- Start GF-P00, then foundation. Use a development branch (proposed `development/fitman-foundation`); confirm repository and package with owner before writing. No CI, deployment, Play submission or public release without explicit authorization.
- Each task has unique ID GF-Pxx-nn, prerequisite IDs, acceptance evidence and status. All tasks initially **TODO**. Dependencies marked with phase IDs mean all mandatory tasks in that phase, including phase exit, are accepted. Each numbered task corresponds to the exact ID prefixed GF-; abbreviations Pxx-nn mean GF-Pxx-nn. Owner decisions are gates, not implied authorization.
- Status workflow: TODO → READY → IN PROGRESS → IMPLEMENTED → VERIFIED → DONE. BLOCKED includes reason, owner/next action and impact; DEFERRED requires documented owner approval and does not bypass mandatory gates. IMPLEMENTED means code exists, not that device or production validation passed.
- For every DONE task attach changed file paths, actual commands/exit codes, test evidence, commit/branch, verification date and reviewer. Never claim device tests, purchase sandbox, content approval or policy compliance without evidence. Keep personal data/test credentials out of commits.
- Prioritize blocked dependencies; execute independent streams in parallel only with isolated work and agreed interfaces. Merge after review. Do not overwrite work. Store real verification evidence in `docs/verification/` and keep this tracker current.
- Avoid placeholder screens, fake records, invented exercise/nutrition values, untested migrations, and silent fallback to cloud. Free logging cannot be gated by network or paywall. Defer optional features only inside existing screens.
- P0 is mandatory unless owner explicitly replaces scope without violating core rules. P1 conditional features must either be fully tested or absent from release UI.

### Progress snapshot
GF-P00 planning baseline established; GF-P01 source implementation began. Zero phases fully accepted pending owner decisions and toolchain verification. Update after each batch (see summary at end for counts). Remaining stages: P00–P14.

## 2. Work breakdown

### GF-P00 — Product lock, technical plan and acceptance contract
**Exit:** PRD and tracker reviewed; development assumptions explicit; repository established; no implementation claims.

| Task ID | Work item | Dependencies | Acceptance evidence | Status |
|---|---|---|---|---|
| GF-P00-01 | Establish repository, development branch, project naming | — | Owner-approved repo/branch; baseline commit recorded; provisional package distinguished from final | DONE |
| GF-P00-02 | Approve PRD, screen map and adult general wellness audience | — | 16 IDs, scope exclusions, user flow and offline contract reviewed; decision record | IMPLEMENTED |
| GF-P00-03 | Define free/premium feature matrix and commercial assumptions | P00-02 | Pricing/product/grace proposals documented; risk owner signoff pending G0; no hardcoded prices | IMPLEMENTED |
| GF-P00-04 | Review catalog, illustration and food data provenance | P00-02 | Content source shortlist, licenses and reviewer responsibility recorded; no scraped proprietary assets | BLOCKED |
| GF-P00-05 | Technical decision records | P00-01, P00-02 | Flutter/Drift/Riverpod/router, schema and time/unit contracts, compatibility target, threat model, backup and SDK boundaries | IMPLEMENTED |
| GF-P00-06 | Establish test/release strategy | P00-05 | Real-device matrix, fixtures, quality gates, signing and release approvals documented | IMPLEMENTED |

### GF-P01 — Flutter foundation, local database and offline initialization
**Exit (G1):** clean static analysis, Android debug APK installed, offline first-launch and database integrity tests evidenced.

| Task ID | Work item | Dependencies | Acceptance evidence | Status |
|---|---|---|---|---|
| GF-P01-01 | Create Flutter Android scaffold | P00 | Compatible toolchains, pinned lockfile, Android launch, flavors/config and gitignore; no mandatory credentials | IN PROGRESS |
| GF-P01-02 | Core theme, app shell, route register | P01-01 | 16 registered routes, no extra destinations; validated navigation contract; no fake completed features | IN PROGRESS |
| GF-P01-03 | Typed domain and unit/clock abstractions | P01-01 | Finite numeric validation, kg/lb cm/in conversions, UTC/local date helpers, injectable clock tests | VERIFIED |
| GF-P01-04 | Drift schema, entities, FKs and indexes | P01-03 | Implement all PRD tables/constraints; generated code compiles; foreign_keys enabled; single live index confirmed | VERIFIED |
| GF-P01-05 | Database migrations and connection lifecycle | P01-04 | Fresh and previous-version fixtures, migration transaction/rollback, WAL and busy handling; no destructive auto-reset | IN PROGRESS |
| GF-P01-06 | Repositories and error mapping | P01-04 | Typed DAO boundaries, serialized writes, parameterized queries, transactional tests and actionable UI-facing errors | IN PROGRESS |
| GF-P01-07 | Versioned seed loader | P01-05, P00-04 | Idempotent checksums/upsert/archival; test fixtures load twice with identical counts; invalid seed rolls back | IN PROGRESS |
| GF-P01-08 | Platform storage/security foundation | P01-01 | Private dirs, secure storage adapter, redacted logs, backup exclusions, permissions baseline, no remote data service | IN PROGRESS |
| GF-P01-09 | Bootstrap S01 and recovery state | P01-02, P01-05, P01-07, P01-08 | Offline launch, no blocking SDK call; corrupt/migration error retry, retain previous data; AC-S01 | IN PROGRESS |
| GF-P01-10 | Run foundation checks and Android smoke | P01-03, P01-06, P01-09 | flutter analyze/test/build apk --debug successful; physical/emulator offline install and restart documented; T01 | BLOCKED |

### GF-P02 — Onboarding, profile and dashboard skeleton
**Exit:** S02/S03 complete; S04 shell binds local data, later features integrated in P06/P08/P09. Owner-authorized development exception: proceed with host verification while G1 Android checks are deferred (not a release gate waiver).

| Task ID | Work item | Dependencies | Acceptance evidence | Status |
|---|---|---|---|---|
| GF-P02-01 | Onboarding S02 | P01 | Offline skip/continue, no login, 200% font, persistent progress; AC-S02 | VERIFIED (host) |
| GF-P02-02 | Profile setup S03 | P01 | Optional fields, adult confirmation, valid minimal profile, unit/default saves; AC-S03 | VERIFIED (host) |
| GF-P02-03 | Preferences repository and settings bindings | P01 | Typed settings and invalid-data recovery; theme/unit changes reactive, no value rewrites | VERIFIED (host) |
| GF-P02-04 | Home dashboard S04 base | P02-02, P02-03 | Local profile, empty state, safe feature navigation as modules land; no invented stats; start/resume integrated P05 | VERIFIED (host base) |
| GF-P02-05 | Tab stacks and onboarding tests | P02-01, P02-02, P02-04 | Fresh/restart, back, tab state, route guards and error retry on Android; T02 partial | PARTIAL / DEVICE DEFERRED |

### GF-P03 — Exercise master data and library
**Exit:** S08/S09 complete; offline reviewed catalog and asset bundle. Content targets may not be fabricated.

| Task ID | Work item | Dependencies | Acceptance evidence | Status |
|---|---|---|---|---|
| GF-P03-01 | Define taxonomy and stable catalog IDs | P01, P00-04 | Equipment, muscle links, roles, load modes, aliases schema; validation tool rejects duplicates | VERIFIED (host) |
| GF-P03-02 | Curate 150–200 exercise records | P03-01 | At least 150 approved entries; each has instructions, caution metadata, source and reviewer; versioned manifest | PARTIAL — 150 drafts, review pending |
| GF-P03-03 | Produce/license offline illustrations | P03-02 | Original/licensed assets, attribution and alt text; checksum/size verification; no remote URLs | PARTIAL — equipment art, movement art pending |
| GF-P03-04 | Bundle and seed catalog | P03-02, P03-03 | Idempotent migration, archive not delete, all asset paths resolve; dataset count/license report | VERIFIED (host) |
| GF-P03-05 | Search and filter DAO | P03-04 | Normalized aliases, muscle/equipment/category intersections, paging and benchmark on target fixture | VERIFIED (host) |
| GF-P03-06 | Exercise Library S08 | P03-05 | Offline search/empty/filter clear, list selection and custom creation sheet; AC-S08 | VERIFIED (host) |
| GF-P03-07 | Exercise Details S09 and favorites | P03-06 | Responsive bundled image/alt, instructions, favorite persistence, picker return; history integrated P06; AC-S09 | VERIFIED (host base) |
| GF-P03-08 | Catalog review and regression | P03-04, P03-07 | Full manifest schema/license check, offline device search, invalid data graceful fallback; T01/T02 | PARTIAL — host checks pass, content/device gates pending |

### GF-P04 — Workout plans and routine builder
**Exit:** S05/S06 functional; 15 reviewed offline templates; no history loss.

| Task ID | Work item | Dependencies | Acceptance evidence | Status |
|---|---|---|---|---|
| GF-P04-01 | Routine/day/exercise domain validation | P01, P03-01 | Nonempty names/days, set/rest/range validation, canonical units, ordering and error fixtures | TODO |
| GF-P04-02 | Plan DAO and transaction-safe reorder | P04-01 | Create/update/archive/clone; rollback on FK/order failure; stable IDs; deletion not destructive to history | TODO |
| GF-P04-03 | Seed 15 reviewed templates | P03-04, P04-02 | Varied equipment/experience, non-prescriptive sample plans; catalog refs valid; seed read-only & clone | TODO |
| GF-P04-04 | Workout Plans S05 | P04-02, P04-03 | Templates/custom tabs and list, details sheet, clone/select/schedule/archive; AC-S05 | TODO |
| GF-P04-05 | Routine Builder S06 | P04-02, P03-06 | Exercise selector return, day/order, target validation, transactional save and discard; AC-S06 | TODO |
| GF-P04-06 | Feature-limit policy boundary | P04-02, P00-03 | Inject entitlement gateway (free default); limit new active custom routines, grandfather downgraded ones; UI and tests | TODO |
| GF-P04-07 | Routine regression suite | P04-04, P04-05, P04-06 | Nested CRUD/reorder/clone/archive and unit conversion; device picker/back; T03 | TODO |

### GF-P05 — Active workout engine and recovery
**Exit:** S07 and Home start/resume fully usable offline; 30 interruption tests pass.

| Task ID | Work item | Dependencies | Acceptance evidence | Status |
|---|---|---|---|---|
| GF-P05-01 | Session state machine and snapshot generation | P04, P01-03 | Transactional start, blank/start-from-plan, 1 live/paused, immutable names/targets, illegal transition tests | TODO |
| GF-P05-02 | Workout set validation and DAO | P05-01 | Immediate confirm/undo/edit/reorder; warm-up/working/drop; mode-required metrics, null semantics, duplicate tap safety | TODO |
| GF-P05-03 | Elapsed and rest clock service | P05-01 | Foreground monotonic + persisted UTC checkpoints, pause/resume, skip, clock-change detection, tests with injected clock | TODO |
| GF-P05-04 | Recovery and lifecycle orchestration | P05-02, P05-03 | Restore exact draft and saved sets after force-stop/reboot, timer reconciliation, safe storage error recovery | TODO |
| GF-P05-05 | Active Workout screen S07 | P05-02, P05-03 | One-handed layout, numeric keyboard, prior values, set actions, timer, no ads/paywall, accessible buttons; AC-S07 | TODO |
| GF-P05-06 | Finish/cancel transaction and summary | P05-01, P05-02, P05-03 | At least one valid set required; completed date captured; double finish idempotent; cancel confirm; summary sheet | TODO |
| GF-P05-07 | Dashboard start/resume strip and route protection | P02-04, P05-04, P05-05, P05-06 | Quick start from S04/S05, persistent strip, second start resumes, back saves; S04 partial | TODO |
| GF-P05-08 | Android lifecycle and offline acceptance | P05-07 | 30 interruption sessions across force-stop, background, reboot, clock anomaly; no lost confirmed sets; T04 | TODO |

### GF-P06 — History and progress analytics
**Exit:** S10/S11 complete, metrics deterministic, S04/S09 history attached.

| Task ID | Work item | Dependencies | Acceptance evidence | Status |
|---|---|---|---|---|
| GF-P06-01 | History queries/date filters | P05 | Local date snapshots, pagination, indexes, deterministic ordering, DST/timezone fixtures | TODO |
| GF-P06-02 | History edit/delete and repeat workflow | P06-01 | Corrections update timestamp, cascade only intended rows, repeat new draft, confirmation/undo semantics | TODO |
| GF-P06-03 | Volume, frequency, streak and duration algorithms | P05-02, P05-06 | Canonical units, PRD inclusion rules, empty/missing load, tie and week-boundary tests | TODO |
| GF-P06-04 | PR/e1RM engine and materialized cache | P06-03 | Eligible set filters, deterministic ties, recompute after change/delete; fixture calculations checked | TODO |
| GF-P06-05 | Workout History S10 | P06-01, P06-02 | Calendar/range, detail sheet, edits/repeat/delete; AC-S10 | TODO |
| GF-P06-06 | Progress Analytics S11 | P06-03, P06-04 | Charts with sparse data, summaries, free filters and premium gated advanced tools; AC-S11 | TODO |
| GF-P06-07 | Integrate Home summaries and Exercise Details history | P06-04, P06-05, P06-06, P05-07, P03-07 | Live local queries after finish/edit/delete, no misleading placeholder metrics; AC-S04/S09 partial | TODO |
| GF-P06-08 | Analytics regression and stress benchmark | P06-07 | Hand-computed independent fixtures, 10k sessions/100k sets perf, chart display; T05/T13 partial | TODO |

### GF-P07 — Body measurements and private progress photos
**Exit:** S12 all CRUD, photo lifecycle, privacy tests pass.

| Task ID | Work item | Dependencies | Acceptance evidence | Status |
|---|---|---|---|---|
| GF-P07-01 | Measurement repository and validation | P01 | Optional measurements, positive finite values/units, dates, CRUD/restart; neutral presentation | TODO |
| GF-P07-02 | Private photo picker/processing/storage | P01-08 | OS picker, size cap, EXIF removal, private thumbnail path, checksum, no broad permission | TODO |
| GF-P07-03 | Photo transaction/cleanup reconciliation | P07-02 | Copy/cancel/failure, delete/retry, orphan reconciliation; no outside-root paths; restart preservation | TODO |
| GF-P07-04 | Body Tracker S12 | P07-01, P07-03, P06-06 | Measurement timeline, photo timeline/compare, add/edit/delete, accessibility; AC-S12 | TODO |
| GF-P07-05 | Body/photo device verification | P07-04 | Denied/cancelled picker, oversized file, rotation, restart, deletion and no network transmission; T06 partial | TODO |

### GF-P08 — Nutrition and hydration journal
**Exit:** S13 fully functional with manual/offline data, safety review, dashboard water integration.

| Task ID | Work item | Dependencies | Acceptance evidence | Status |
|---|---|---|---|---|
| GF-P08-01 | Food catalog curation and validation | P00-04, P01-07 | Documented licensed local foods, basis/unit/source and nullable fields; no invented nutrient claims | TODO |
| GF-P08-02 | Food master search/custom editor | P08-01, P01-06 | Bundled and own foods locally searchable, invalid data rejected, snapshots unaffected by master changes | TODO |
| GF-P08-03 | Meal/log calculations/repository | P08-02, P01-03 | Grams/servings, partial totals, meal/date filters, edits/delete recalc; synthetic tests | TODO |
| GF-P08-04 | Water log and user-defined goals | P01-06, P01-03 | mL data, date totals, undo, optional neutral targets; no automatic restrictive goals; validation | TODO |
| GF-P08-05 | Nutrition Tracker S13 | P08-03, P08-04 | Daily journal, meal tabs, entry/edit, totals and unknowns, hydration; AC-S13 | TODO |
| GF-P08-06 | Home hydration integration | P08-04, P06-07 | Water quick-add/undo and local-day summary refresh; AC-S04 | TODO |
| GF-P08-07 | Nutrition safety and device testing | P08-05, P08-06 | Review copy/targets/calculation; no deficit or dieting outputs, snapshots, timezone, offline; T06/T13 partial | TODO |

### GF-P09 — Fitness tools and reminders
**Exit:** S14 complete and S16 reminders wired; safety and scheduling test evidence.

| Task ID | Work item | Dependencies | Acceptance evidence | Status |
|---|---|---|---|---|
| GF-P09-01 | Standalone stopwatch/rest utility | P05-03 | Accurate pause/resume/skip/reset and lifecycle restoration, no conflict with workout timer | TODO |
| GF-P09-02 | Plate loading engine | P01-03 | Bar/plate inventory and symmetrical loading; unattainable remainder, no negative loads, fixtures | TODO |
| GF-P09-03 | e1RM and BMI calculators | P06-04, P01-03 | Formula/eligibility/unit/invalid input tests, estimate limitations/no load or body-weight prescription | TODO |
| GF-P09-04 | BMR/TDEE optional P1 | P09-03, P08-07 | Independent formula and safety review, adult neutral estimates only; no intake/deficit targets; otherwise documented defer and remove UI | TODO |
| GF-P09-05 | Fitness Tools S14 | P09-01, P09-02, P09-03, P09-04 | Tabs/sheets, calculators work offline, inputs/units/limits accessible; AC-S14; approved defer accepted for P09-04 | TODO |
| GF-P09-06 | Local reminders service | P01-08, P02-03 | Opt-in permission, recurring workout/hydration, timezone/DST, cancel/reschedule; no exact alarm | TODO |
| GF-P09-07 | Settings reminder controls and verification | P09-06, P09-05 | Contextual permission denial safe, preferences persisted, real-device scheduling and utility tests; AC-S16 partial/T05 | TODO |

### GF-P10 — Backup, restore, reports and settings
**Exit:** S16 complete except monetization privacy entry, restore fault tests pass, data not lost or leaked.

| Task ID | Work item | Dependencies | Acceptance evidence | Status |
|---|---|---|---|---|
| GF-P10-01 | Backup format/version and crypto service | P01-08, P00-05 | Authenticated AES-GCM + calibrated KDF via reviewed library, unique salt/nonce, tamper/wrong passphrase tests, no secrets logs | TODO |
| GF-P10-02 | Export consistent relational snapshot & photos | P06, P07, P08, P09-06, P10-01 | Transactional logical data, checksums, optional photos, excludes entitlement/device keys, bounded IO | TODO |
| GF-P10-03 | Import validation/preview | P10-01, P10-02 | Reject malformed/oversized archive, path traversal, duplicates, unsupported schema and FK violations before mutation | TODO |
| GF-P10-04 | Atomic restore and crash recovery | P10-03 | Stage/checkpoint/switch/reopen, rollback after fault injection, photos and DB consistent, no restored entitlement | TODO |
| GF-P10-05 | Android document picker/export workflow | P10-04 | User-mediated path, cancel harmless, permissions, insufficient space error, successful real-device round trip | TODO |
| GF-P10-06 | CSV and PDF report generation | P06-06, P07-04, P08-05 | Real local data, units/labels, CSV formula sanitization, pagination, no implicit upload, premium gateway | TODO |
| GF-P10-07 | Profile & Settings S16 | P02-03, P09-07, P10-05, P10-06 | Units/themes/reminders/privacy info/export/import/help; consent/manage entries wired P11; AC-S16 partial | TODO |
| GF-P10-08 | Confirmed local wipe | P10-07, P07-03 | Clears user data/private photos and reminders, reseeds catalog, preserves purchase management separation; failure recoverable | TODO |
| GF-P10-09 | Backup, reports, permissions and restore tests | P10-08 | Wrong key/tamper/missing file, older version, interrupted restore, large archive, valid restore counts, T07 | TODO |

### GF-P11 — AdMob and Play Billing (online optional)
**Exit (G4):** sandbox/device evidence and owner risk acceptance; no production monetization until approved. If owner credentials unavailable, retain test evidence, mark live gate BLOCKED, do not simulate live success.

| Task ID | Work item | Dependencies | Acceptance evidence | Status |
|---|---|---|---|---|
| GF-P11-01 | Monetization configuration & SDK boundary | P01, P00-03 | Test/prod flavors, latest compatible approved SDK, no remote DB/service account; missing config fail-closed | TODO |
| GF-P11-02 | UMP consent adapter and privacy entry | P11-01, P10-07 | Refresh on launch, canRequestAds gate, required privacy option and consent changes; offline/error safe; AC-S16 | TODO |
| GF-P11-03 | Ad lifecycle and cap state machine | P11-02, P05-01 | Free only, suppressed active/paused/onboarding/restore, 3 completed sessions + 24h + max 1/day, race-safe, dispose | TODO |
| GF-P11-04 | Native/banner approved placements | P11-03, P03-06, P06-05 | S04/S08 native + S10 banner, no layout jumps or no-fill blocker, labelled ads/test IDs | TODO |
| GF-P11-05 | Interstitial natural completion exit | P11-03, P05-06 | No back/start/finish-tap ad, cap persistence, dismiss/fail recover, single show; T08 | TODO |
| GF-P11-06 | Optional rewarded report preview P1 | P11-03, P10-06 | Opt-in, reward only provider callback once, no core access gated; otherwise owner-approved defer and remove UI | TODO |
| GF-P11-07 | Billing product query and stream lifecycle | P11-01 | Subscribe before UI, localized product details, reconnect/query owned products, pending/error/cancel/no store; test adapter | TODO |
| GF-P11-08 | Entitlement verification/cache service | P11-07, P01-08 | Expected package/product and purchased only, acknowledge/retry idempotent, secure cached observation bounded grace and rollback detection, query success reconciliation | TODO |
| GF-P11-09 | Free/premium feature integration | P11-08, P04-06, P06-06, P10-06 | Existing data remain accessible on downgrade, unlimited creation while premium, ads disposed on grant, no session interruption | TODO |
| GF-P11-10 | Premium screen S15 and subscription management | P11-07, P11-08 | Localized Play prices/renewal terms, store sheet, restore/manage, offline/pending/no product states; AC-S15 | TODO |
| GF-P11-11 | AdMob device and privacy regression | P11-04, P11-05, P11-06, P11-09 | Test IDs, denied consent/no fill/offline/duplicate callbacks, cap and suppression; T08; approved P1 defer allowed | TODO |
| GF-P11-12 | Play Billing license-test/device matrix | P11-10, P11-09 | Owner-authorized internal/license tests for purchase/pending/cancel/ack/restore/expiry/renewal; cached grace evidence; T09 | TODO |
| GF-P11-13 | Owner approval of client-only risk and store configuration | P11-12 | IDs/prices/regions, product/base plans, grace decision, weaker verification/refund detection documented and accepted; no unauthorized upload | TODO |

### GF-P12 — Premium UI/UX, accessibility and performance
**Exit:** every screen visual/functional audit, no unusable UI.

| Task ID | Work item | Dependencies | Acceptance evidence | Status |
|---|---|---|---|---|
| GF-P12-01 | Design system and theme audit | P02, P03, P04, P05, P06, P07, P08, P09, P10, P11-10 | Cohesive color/typography/spacing; light/dark, contrast and responsive layout; visual before/after | TODO |
| GF-P12-02 | S01–S06 walkthrough | P12-01 | Empty/populated/error/recovery, no clipping, back and keyboard; real screenshots and AC-S01–06 | TODO |
| GF-P12-03 | S07–S10 walkthrough | P12-01 | One-hand logging, timer, selection, charts/history, screen reader labels, errors; AC-S07–10 | TODO |
| GF-P12-04 | S11–S16 walkthrough | P12-01 | Analytics readable, body/nutrition neutral, tools/settings/paywall clear; AC-S11–16 | TODO |
| GF-P12-05 | Accessibility and adaptive layout | P12-02, P12-03, P12-04 | 200% font, TalkBack, contrast, 48dp, 360/393/430/600dp, landscape/reduced motion; T02 | TODO |
| GF-P12-06 | Performance optimization | P06-08, P08-07, P10-09, P12-05 | Benchmark cold launch and search, long lists, seeds, imports, photo memory, p95 target with device/OS; T10/T13 | TODO |

### GF-P13 — Full offline, functional, security and release regression
**Exit (G2/G3):** all mandatory features and device tests pass, no unresolved P0/P1 defect. P11 sandbox/owner gate may block monetized delivery but must not prevent offline QA.

| Task ID | Work item | Dependencies | Acceptance evidence | Status |
|---|---|---|---|---|
| GF-P13-01 | Full static checks and deterministic tests | P12-05 | Format check, flutter analyze, unit/widget/DB and fixture results with exit codes/no unresolved warnings | TODO |
| GF-P13-02 | End-to-end offline first-run matrix | P12-05 | Airplane mode fresh install → log → history → analytics → nutrition → backup; S01–S16 reachable except online store transaction; T01/T02/T03 | TODO |
| GF-P13-03 | Lifecycle/clock/stress retest | P05-08, P06-08, P12-06 | Force-stop/reboot/reopen, time change, 30 sessions no lost sets, many rows benchmarks; T04/T10/T13 | TODO |
| GF-P13-04 | Calculation/measurement/nutrition verification | P06-08, P07-05, P08-07, P09-07 | Independent expected results incl nulls/units/streak/PRs, body photo + food safety checks; T05/T06 | TODO |
| GF-P13-05 | Backup and migration adversarial retest | P10-09 | File integrity, fault injection, invalid inputs/archive, migrate/rollback, data recovery; T07 | TODO |
| GF-P13-06 | Permissions and network/SDK privacy audit | P11-02, P11-09, P10-09 | Merged manifest, only permitted SDK connections when online, no health content in ad payload/logs, backup flags; T11 | TODO |
| GF-P13-07 | Monetization regression | P11-11, P11-12 | T08/T09, no production ads/test artifacts, no automatic premium during pending or canceled; gate blocked if device credentials missing | TODO |
| GF-P13-08 | Defect sweep and retest | P13-01, P13-02, P13-03, P13-04, P13-05, P13-06 | Defect log severity/status, root fixes/retest, zero P0/P1; P13-07 monetization release still gated | TODO |
| GF-P13-09 | Content/license and feature acceptance signoff | P03-08, P04-07, P08-07, P12-05, P13-08 | Exercise/food/template review records, all 16 AC checklist; G2/G3 decision evidenced | TODO |

### GF-P14 — Release APK/AAB and Play Store preparation
**Exit (G5):** signed release candidate and store packet ready; publish remains separately authorized.

| Task ID | Work item | Dependencies | Acceptance evidence | Status |
|---|---|---|---|---|
| GF-P14-01 | Verify policy and Android compatibility | P13-06 | Current Play target/API, billing SDK, health apps/data safety, ads, audience/content rating, policy requirements checked with date and official links | TODO |
| GF-P14-02 | Store privacy/legal/support material | P14-01, P11-13 | Accurate SDK collection, local data wipe/export and purchase terms, owner privacy URL/support and review; no unsupported claims | TODO |
| GF-P14-03 | Final version/package and signing setup | P00-01, P14-01 | Owner approves identifier and version, ignored key.properties, keystore not in Git, fingerprint and config verification | TODO |
| GF-P14-04 | Build signed release APK/AAB | P13-09, P13-07, P14-03, P11-13 | flutter build apk --release and appbundle --release, actual files checksums, manifest/ABI/signature verify, debug/test overrides absent | TODO |
| GF-P14-05 | Release install/upgrade smoke | P14-04 | Clean and previous-version installs on representative phones, offline logging/restore, purchase/test track where authorized; T12 | TODO |
| GF-P14-06 | Listing assets and metadata | P13-09, P14-02 | Real screenshots, icon/banner, descriptions, accurate offline/online caveat, licensed assets, accessibility and store dimensions validated | TODO |
| GF-P14-07 | Release candidate evidence and owner acceptance | P14-05, P14-06 | All gates G0–G5 and test logs, blockers/known limitations documented, no P0/P1, rollback/upgrade plan, owner signoff | TODO |
| GF-P14-08 | Authorized Play internal/production release (optional separate authorization) | P14-07 | Explicit owner approval and desired track; actual console receipt/prelaunch checks and release notes, otherwise remain TODO/BLOCKED | TODO |

## 3. Dependency map and recommended batches

- Batch A: P00 → P01; foundation must land first. P00 commercial, content research and repository decisions can progress independently.
- Batch B: P02 onboarding, P03 catalog and P07-01/02 body foundation can proceed in parallel after P01; P08-01 content review likewise independent. P07 screen integration waits P06.
- Batch C: P04 after catalog, then P05 session engine. Nutrition P08 database/UI can run in parallel; water dashboard integration waits P06. Independent utilities (P09-02) can run after P01.
- Batch D: P06 history/analytics after P05; complete P07/P08/P09 integration. No parallel schema refactors without a single migration owner.
- Batch E: P10 backup/report after domain contracts stabilize. P11 SDK interfaces/config may begin after P01 but full wiring depends on P05/P10. Billing and ad adapters can be separate branches; merge through entitlement gateway.
- Batch F: P12 polish, P13 regression, P14 release. Tests run as each feature lands; final regression never substitutes for earlier evidence. Do not start P14 signed release until G2–G4 satisfied.

**Critical path:** P00 → P01 → P03 → P04 → P05 → P06 → P10 → P11 integration → P12 → P13 → P14. Priority is first successful offline workout loop; nutrition, images, tools and monetization follow.

## 4. Screen acceptance checklist

One row per app-owned screen; mark only after real-device acceptance (all start TODO).

| Screen | Primary implementation task(s) | Acceptance test | Status |
|---|---|---|---|
| S01 Splash | P01-09 | AC-S01/T01 | TODO |
| S02 Onboarding | P02-01 | AC-S02/T02 | VERIFIED (host) |
| S03 Profile Setup | P02-02 | AC-S03/T02 | VERIFIED (host) |
| S04 Home | P02-04, P05-07, P06-07, P08-06 | AC-S04/T02/T04/T06 | IMPLEMENTED (base only) |
| S05 Workout Plans | P04-04, P04-06 | AC-S05/T03 | TODO |
| S06 Routine Builder | P04-05 | AC-S06/T03 | TODO |
| S07 Active Workout | P05-05, P05-06 | AC-S07/T04 | TODO |
| S08 Exercise Library | P03-06 | AC-S08/T01/T02 | VERIFIED (host; content draft) |
| S09 Exercise Details | P03-07, P06-07 | AC-S09/T02/T05 | IMPLEMENTED (host base) |
| S10 Workout History | P06-05 | AC-S10/T03/T05 | TODO |
| S11 Progress Analytics | P06-06, P10-06 | AC-S11/T05 | TODO |
| S12 Body Tracker | P07-04 | AC-S12/T06 | TODO |
| S13 Nutrition Tracker | P08-05 | AC-S13/T06 | TODO |
| S14 Fitness Tools | P09-05 | AC-S14/T05 | TODO |
| S15 Premium | P11-10 | AC-S15/T09 | TODO |
| S16 Profile & Settings | P10-07, P10-08, P11-02 | AC-S16/T07/T11 | PARTIAL (preferences subset) |

## 5. Test cases and release evidence

Use synthetic user data, reproducible fixtures, independent expected results, and real Android devices. All initial results NOT RUN.

| Test ID | Minimum executable cases and expected result | Owner/gate task | Result |
|---|---|---|---|
| T01 | Fresh offline seed succeeds; repeated launch identical counts; old schema preserves data; invalid seed/migration rolls back and recovery offered | P01-10/P13-02 | NOT RUN |
| T02 | All 16 screens, tab back, onboarding skip, screen reader, 200% font, keyboard/landscape, no extra route; visible buttons | P12-05/P13-02 | NOT RUN |
| T03 | Duplicate start refused/resume existing, duplicate save/finish idempotent, reorder valid, nested rollback, archive/catalog and routine delete preserve history | P04-07/P13-02 | NOT RUN |
| T04 | 30 sessions across force-stop during set/rest, background, reboot, pause, clock change; exact confirmed data, valid times, no duplicates | P05-08/P13-03 | NOT RUN |
| T05 | 100kg×5 eligible working set volume 500 kg·reps; Epley estimate ≈116.67kg; rep=1 uses observed; assistance/warmup excluded by policy; edit invalidates PR; nulls/sparse/date ties; plate remainder and unit roundtrip | P06-08/P13-04 | NOT RUN |
| T06 | 150g of approved test item 100g basis yields 1.5× known nutrients; missing stays unknown; user-entered label/meal edits; water undo; date snapshots; photo picker/cancel/restart/delete; no restrictive recommendations | P08-07/P13-04 | NOT RUN |
| T07 | Round trip counts/checksums, optional photos; wrong passphrase/tamper/path traversal/bomb/unsupported version rejected, interrupted restore rolls back, no entitlement import | P10-09/P13-05 | NOT RUN |
| T08 | Test ads only, UMP denial/error/offline/no fill, duplicate callback safe, cooldown and daily cap, paid suppression, no ad in active/paused draft | P11-11/P13-07 | NOT RUN |
| T09 | License tester pending no grant; successful expected product grants and acknowledges; restore, already-owned, cancellation, renew/expiry query, offline grace, clock rollback, no entitlement from backup | P11-12/P13-07 | NOT RUN |
| T10 | Record device, OS, build, cold startup p95 and search p95; proposed <5s usable fresh start excluding OS dialogs, <250ms warmed query, no ANR; repeat 20 runs | P12-06/P13-03 | NOT RUN |
| T11 | Permission/manifest review, local backup exclusions, no unintended SDK/health data transmissions, no sensitive logs, consent options/production IDs, privacy links | P13-06/P14-01 | NOT RUN |
| T12 | Analyze/test/build successful, signed APK install/upgrade, AAB verify signing/ABIs, release smoke and authorized Play prelaunch | P14-04/P14-05 | NOT RUN |
| T13 | 10k sessions/100k sets, 10k logs, 100 photos, index/pagination query plan, restore/report memory and timing measured; no crash/OOM | P12-06/P13-03 | NOT RUN |

### Commands (run locally, record results; not executed by preparing this document)

```bash
flutter --version
flutter doctor -v
flutter pub get
dart run build_runner build --delete-conflicting-outputs
dart format --output=none --set-exit-if-changed lib test integration_test
flutter analyze
flutter test
flutter devices
flutter test integration_test -d <device-id>
flutter build apk --debug
# With local ignored signing configuration and owner approval:
flutter build apk --release
flutter build appbundle --release
```

Actual test folders, device IDs, flavors and build script flags depend on implementation. Check generated Android SDK compatibility, merged release manifest, app signing verification via Android tools, artifact hashes, and network behavior. Use test ad units and licensed Play testers; never charge real test users accidentally or commit credentials. Record unavailable verification as BLOCKED.

## 6. Gate register

| Gate | Required evidence | Decision |
|---|---|---|
| G0 Product lock | P00 decisions; owner accepts target audience, package, scope and monetization trade-offs (specific client-only risk formalized G4) | PENDING |
| G1 Foundation | P01-10 real APK/device, migration/seed offline checks | DEFERRED BY OWNER (not accepted) |
| G2 Functional MVP | P13-09; all 16 acceptance checks and content provenance | PENDING |
| G3 Reliability/privacy | P13-08; T01–T07/T10/T11/T13 with documented device results, no unresolved P0/P1 | PENDING |
| G4 Monetization | P11-11 to 13 + P13-07; consent/SDK tests and owner acknowledges client-only purchase verification risks | PENDING |
| G5 Release candidate | P14-07; signed artifacts, current policy checklist, real-device smoke, approved store materials | PENDING |

Do not equate G5 with publication approval. G4 requires store test access; if unavailable, provide offline QA build with ads/billing disabled or test-only and mark G4 blocked. Production-ready status only after all gates. A client-only app cannot provide server-grade fraud protection/realtime revocation, and no backend is to be added unless user changes requirement.

## 7. Risk, decision and issue log

| ID | Risk or decision | Mitigation / owner action | State |
|---|---|---|---|
| R01 | Client-side subscription verification can be tampered with, stale or delayed | Bounded grace, client query and acknowledgment, no developer secrets; owner acceptance before release | OPEN |
| R02 | Ad/consent SDK online unavailable | Fail closed, no launch blocking, no ad layout gaps, test-only until approved | OPEN |
| R03 | Wrong/infringing exercise/food content | Review/license manifest, assets local, manual nutrition input, minimum reviewed threshold | OPEN |
| R04 | Sensitive body photos/logs exposed | Private storage, export opt-in, authenticated backup, no health targeting/logs; manifest audit | OPEN |
| R05 | Corrupt DB or interrupted restore | Versioned migration, staging, rollback, safe recoverability, fault tests | OPEN |
| R06 | Local records lost on reinstall/device loss | User-initiated backup prompt and export/restore; no cloud promised | OPEN |
| R07 | Scope creep beyond 16 | Route register, sheets/tabs, PRD change control | OPEN |
| R08 | Fitness estimates or nutrition UI interpreted as prescription | Adult general wellness, neutral estimates, omit unsafe output; content/safety review | OPEN |
| R09 | Current Play policy or SDK changes | Recheck official docs at integration/release; record review, no assumed approval | OPEN |
| R10 | Android signing or account unavailable | Owner credentials kept locally, gate blocked; no fake release claims | OPEN |
| R11 | Large data/photo performance | Indexes, pagination, capped sizes, isolates and stress fixture | OPEN |

### Decision record template
| Decision ID | Date | Decision / alternatives | Owner | Impact |
|---|---|---|---|---|
| D001 | Pending | Final app name, unique package, Android baseline | Product owner | P00/P14 |
| D002 | Pending | Product IDs, pricing, billing grace, lifetime option, no-backend risk | Product owner | P11 |
| D003 | Pending | Exercise/food sources, reviewer and licenses | Content owner | P03/P04/P08 |
| D004 | Pending | BMR/TDEE and rewarded preview optional release flags | Product/safety owner | P09/P11 |
| D005 | Pending | Privacy URL, support, signing/console and launch region | Product owner | P14 |

### Per-task evidence record (copy when work begins)

- Task ID / status:
- Branch / base commit / resulting commit:
- Files changed:
- Dependency evidence:
- Acceptance criteria verified:
- Commands and actual exit codes:
- Device / OS / Flutter / app build / test mode:
- Screenshots or verification log paths:
- Known limitations / blocked criteria:
- Review and completion date:

### Defect record template
| Bug ID | Screen/feature | Severity (P0 critical/P1 major/P2 minor) | Steps, expected/actual | Fix commit | Retest evidence | Status |
|---|---|---|---|---|---|---|
| — | — | — | — | — | — | No defects recorded; application not yet built |

## 8. Agent handoff instructions

Read both files completely before editing. Start GF-P00 and verify repository baseline. Work through dependencies, use genuine production implementations behind interfaces, no online database or required login. Keep static/test checks as tasks land, do not run GitHub Actions or publish without explicit owner authorization. Update status and evidence for each task, never mark an unexecuted Android or store test done. If owner access or content review blocked, proceed with independent offline tasks and clearly mark gate blocked. Final deliverable is a premium, verified Android app with exactly 16 screens and optional ads/subscriptions.

## 9. Progress by phase

| Phase | Tasks | DONE | Overall |
|---|---:|---:|---|
| GF-P00 | 6 | 1 | IN PROGRESS |
| GF-P01 | 10 | 0 | ANDROID ACCEPTANCE DEFERRED BY OWNER |
| GF-P02 | 5 | 0 | HOST VERIFIED; device deferred |
| GF-P03 | 8 | 0 | HOST VERIFIED; content/device gates pending |
| GF-P04 | 7 | 0 | TODO |
| GF-P05 | 8 | 0 | TODO |
| GF-P06 | 8 | 0 | TODO |
| GF-P07 | 5 | 0 | TODO |
| GF-P08 | 7 | 0 | TODO |
| GF-P09 | 7 | 0 | TODO |
| GF-P10 | 9 | 0 | TODO |
| GF-P11 | 13 | 0 | TODO |
| GF-P12 | 6 | 0 | TODO |
| GF-P13 | 9 | 0 | TODO |
| GF-P14 | 8 | 0 | TODO |
| **Total** | **116** | **1** | **In progress** |


## GF-P01B — Foundation verification sub-batch (8 subtasks, tracked separately)

| Task | Status | Evidence / remaining work |
|---|---|---|
| GF-P01B-01 | VERIFIED (toolchain install) | Flutter 3.50.3/Dart 3.14.3 release archive SHA-256 verified; Android API 36, build-tools 36.0.0 and platform tools archive checksums verified; Java 21. No attached device. |
| GF-P01B-02 | IMPLEMENTED | Rendered the installed Flutter SDK Android Kotlin templates and copied its Gradle wrapper, added privacy configuration; static source tests pass. Flutter CLI generation stalled; build verification remains pending. |
| GF-P01B-03 | BLOCKED | Dart pub online timed out during version lookups; offline exit 69 (build_runner absent), no lockfile. |
| GF-P01B-04 | BLOCKED | Requires dependency resolution; no generated code. |
| GF-P01B-05 | IMPLEMENTED | Typed singleton profile/settings repositories, streams, provider wiring contracts and unit tests; Flutter compilation pending. Other feature repositories will follow their phases. |
| GF-P01B-06 | IMPLEMENTED | Platform secure storage adapter with non-destructive error behavior and Android backup exclusions; on-device encryption/Keystore verification pending. SQLite itself is not encrypted. |
| GF-P01B-07 | PARTIAL / BLOCKED | Dart formatting executed; 9 Python SQLite/config tests passed; Flutter analysis and Dart test suite require dependencies and generated code. |
| GF-P01B-08 | BLOCKED | APK depends on P01B-03/04/07; adb reports no devices. No APK produced. |

Historical GF-P01B gate decision: G1 was not accepted and GF-P02 was locked. Superseded for development sequencing only by the owner decision below (GF-P02); Android acceptance remains unpassed. Sub-batch tasks supplement the original 116 task register (not double-counted).

## GF-P01C — Foundation completion and verification

| Task | Status | Actual evidence / remaining work |
|---|---|---|
| GF-P01C-01 | VERIFIED | Official package metadata/archive retrieval via temporary local relay; 101 downloaded hosted archives independently SHA-256 checked; canonical pub.dev lockfile normalized then offline resolver succeeded, including integration_test. |
| GF-P01C-02 | VERIFIED | Drift 2.36.0 / drift_dev 2.36.0 generator succeeded; fixed keyword escaping for app_settings.key; generated source checked in. Removed obsolete sqlite3_flutter_libs duplicate native library dependency after sqlite3 v3 selection. |
| GF-P01C-03 | VERIFIED (host) | Fixed nullable typed settings insert, database provider override and lint issues. Dart analyzer: no issues found. Android compilation still blocked. |
| GF-P01C-04 | VERIFIED (host) | Flutter host suite: 9/9, including real-file reopen and unsupported-version non-destructive recovery; Python SQLite and Android source configuration suite: 9/9. |
| GF-P01C-05 | BLOCKED | Verified Gradle 9.5.0 distribution; local assembleDebug failed resolving Flutter build plugin org.gradle.kotlin.kotlin-dsl:6.5.7 (Java network unreachable). No APK generated. |
| GF-P01C-06 | PARTIAL | Real-file SQLite persistence passes on host. Prepared Android app-private database and secure-storage integration tests, no connected adb device; native Keystore, process restart and Android manifest verification not run. |
| GF-P01C-07 | PARTIAL | Tracker and evidence updated; G1 remains pending because APK/device acceptance cannot be claimed. GF-P02 was locked at this batch (superseded for development sequencing by owner direction in GF-P02 below). |

Sources/evidence: docs/verification/GF-P01C.md. No CI, publishing or backend introduced.


## GF-P01D — Local Android acceptance

| Task | Status | Actual evidence / remaining work |
|---|---|---|
| GF-P01D-01 | PARTIAL | NDK r28c installed and archive checksum matched; temporary Maven relay resolved previously failing Gradle plugin markers and transitive metadata. Complete Maven dependency closure not verified. |
| GF-P01D-02 | BLOCKED | Local assembleDebug exited 124 after the 320-second limit while resolving dependencies. No APK produced. Finish dependency resolution, then build and record APK checksum. |
| GF-P01D-03 | IMPLEMENTED, NOT DEVICE VERIFIED | Merged-manifest checker, five synthetic fixture tests passing. No merged Android manifest produced/inspected yet. |
| GF-P01D-04 | BLOCKED | Existing on-device isolated SQLite and native secure-storage tests ready; adb device list empty. 9 host Flutter tests pass; no Android result. |
| GF-P01D-05 | IMPLEMENTED, NOT DEVICE VERIFIED | Two-phase process-restart integration test with unique test fixture, secure namespace, PID and SQLite integrity verification; clean analysis, device execution pending. Actual application offline restart smoke test also pending. |
| GF-P01D-06 | BLOCKED | G1 not accepted; GF-P02 was locked at this batch (superseded for development sequencing by owner direction in GF-P02 below). Local verification runbook and evidence recorded. |

Verification: docs/verification/GF-P01D.md and docs/verification/GF-P01D-runbook.md. Flutter host analysis clean, 9/9 host tests and 14/14 Python tests passed. No new screens, backend, online database, CI or release changes. Original 116 tasks unchanged; sub-batch tasks are tracked separately.

## GF-P02 — Implementation evidence and owner-authorized sequencing exception

Owner instruction, 18 December 2026: start GF-P02 and stop Android build and
native device verification. This permits continued host-verified implementation
only. No G1 acceptance claim, APK, device test, release or CI is authorized by
that instruction. Resume deferred Android acceptance only on owner direction.

| Task | Result / evidence |
|---|---|
| GF-P02-01 | S02 introduction/skip and explicit back persist intro progress; host widget test at 360×740 dp and 200% text; offline, no login. |
| GF-P02-02 | S03 requires adult confirmation only; optional nickname, experience, goal, weight/height and units. Atomic profile/settings/completion; weight in body_measurements kg, height in typed profile.height_cm setting. Reopen, validation, rollback and duplicate-save tests pass. |
| GF-P02-03 | S16 preference subset (system/light/dark, kg/lb, cm/in), live theme; malformed setting fallback; canonical values unchanged by preference changes. Full Settings/Profile features remain P10. |
| GF-P02-04 | S04 real profile greeting, local goal, recent completed workouts and empty state, reactive query. No fabricated activity. Workout, progress, nutrition and start/resume actions deferred to assigned phases. |
| GF-P02-05 | GoRouter stage guards; indexed Home/Profile tab shell, host back navigation and reactive theme tests; native tab lifecycle, device layout/error-retry verification deferred. |

Full evidence: docs/verification/GF-P02.md. 15/15 Flutter and 14/14 Python host
tests pass, analyzer clean. No new app-owned screen IDs; S01/S02/S03/S04 and
S16 (partial) exposed. Keep other destinations inaccessible until implemented.

## GF-P03 — Offline exercise catalog and library verification

Owner instruction: implement all eight tasks in parallel where possible, host
tests only, no Android builds/native tests or CI. Implementation streams:
three isolated 50-record content shards, seed/DAO, UI, integration/assets and
consolidated verification. Content-review and release gates are not waived.

| Task | Actual implementation / acceptance |
|---|---|
| GF-P03-01 | Stable IDs and existing taxonomy; normalized aliases, categories/difficulty/load modes, primary/secondary relationships; duplicate and invalid-data validation. |
| GF-P03-02 | 150 original draft records (50 upper, 50 lower, 50 core/arms), original text and cautions; no independent reviewer approval claimed. Release requires review of each record. |
| GF-P03-03 | 5 original equipment PNG illustrations, offline packaged and checksummed, accessible alt text; not movement demonstrations. Exercise-specific technique illustrations/review pending. |
| GF-P03-04 | Versioned manifest, checksum verification, transaction validation/upsert/archival, protects custom records/history and favorites; no schema migration. |
| GF-P03-05 | Normalized alias search, literal parameter binding, muscle/equipment/category intersections, favorites and deterministic paging. 30 host queries in 19 ms in final run, not a device benchmark. |
| GF-P03-06 | S08 searchable library, filtering, clear/reset, paging, favorite toggles, custom exercise sheet, empty and error/retry states. Home link and onboarding route guard tested. |
| GF-P03-07 | S09 local details, equipment image with alt/fallback, original draft instructions/cautions, muscles and favorites. Reusable picker callback tested; workout/history integration later. |
| GF-P03-08 | 24/24 Flutter + 18/18 Python host checks, clean Dart analysis. Content approval and actual Android acceptance remain pending. |

See docs/verification/GF-P03.md. The development build exposes 150 draft
records, not a professionally approved exercise guide. No new screen IDs,
network/API, backend, ads or billing. All 16 screen IDs remain locked.
