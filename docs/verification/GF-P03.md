# GF-P03 — Offline exercise catalog and library

Date: 18 December 2026. Branch: development/fitman-foundation.
Base: f2e19a9f53bc48585448bf2896fce2f2d9ea8ea5.

## Scope

Owner authorized parallel development, host-only verification and a branch
commit; no Android build/native verification, CI, deployment, publication or
main changes. G1 Android acceptance remains deferred. The 16-screen registry
is unchanged; S08 and S09 now exposed via Home. P04 can reuse the optional
picker callbacks but routine creation and exercise history are not implemented
in this phase.

## Content and provenance

- 150 distinct original draft exercises in three 50-record source shards.
  Equipment distribution: 42 dumbbell, 38 bodyweight, 28 cable, 23 machine,
  19 barbell. Categories: 147 strength, 2 cardio, 1 mobility.
- Each record has a stable ID, name, aliases, equipment, category, difficulty,
  load mode, primary/secondary muscles, original instructions and caution text.
- No external dataset, scraped asset, third-party exercise image or paid API
  used. Original draft text/illustrations are bundled; source reference and
  manifest explicitly flag independent review pending. No invented reviewer
  identity or approval, no personalized training prescription.
- Five original raster equipment illustrations (bodyweight mat, barbell,
  dumbbells, selectorized machine, cable station), with alt text and SHA-256
  and byte counts in the manifest. They identify equipment; they are NOT
  exercise-specific movement illustrations or technique demonstrations.
- Review gate: a qualified independent reviewer must validate each exercise's
  instructions, cautions, classifications and suitability, recording reviewer,
  date, corrections and approval. Original/licensed exercise-specific movement
  art requires separate review and attribution before claiming GF-P03-03
  complete. Development build labels draft guidance and equipment pictures.
- Source shards are not shipped separately; only combined manifest and PNGs
  are packaged. Rebuild deliberately with
  `python verification/build_exercise_assets.py` (Python + Pillow), bump
  manifest version for any released content change, then rerun validations.
  Do not change version-1 content after installation without a version bump.

## Implementation and data integrity

Existing SQLite schema reused; no migration or new runtime dependency.
ExerciseBundle verifies bundled artwork bytes/checksums before ExerciseSeed.
Seed validates taxonomy, normalized duplicate IDs/names/aliases, enum fields,
muscle roles, local paths and content version/checksum, applies atomically,
archives retired master records instead of deleting, and keeps custom records
and history/favorites intact. Invalid seed fails safely with startup retry;
does not reset user database. Repository uses parameterized literal search and
intersecting filters with stable paging. Custom records receive a separate
ID namespace and are local only. Favorites persist. S08 has search, filters,
paging, favorite actions, custom creation sheet, empty/error/retry states.
S09 has image alt text/fallback, muscle links, instructions, caution and
favorite status; optional picker callback works; history deferred to P06.

## Actual host verification

| Check | Result |
|---|---|
| dart analyze | exit 0; no issues found |
| flutter test --no-pub --reporter expanded (installed CLI snapshot; no device) | exit 0; 24/24 |
| python -m unittest discover -s verification -v | exit 0; 18/18 |
| Actual bundled manifest seed twice, SQLite file reopen, paging and favorite | Passed, 150 records |
| 30 repeated local search queries on 150-record fixture | 19 ms in final host run (diagnostic only) |

New Flutter coverage: 5 repository tests (normalization/filtering/paging,
version/archive/favorite preservation, custom records, invalid seed rejection
and transactional rollback), 1 bundled catalog/reopen test, 3 widget tests
(search/empty/detail/favorites/picker at 200% text, actual master image and
draft label, missing detail recovery). Existing onboarding widget test now
checks Home -> S08 -> back and pre-setup S08 guard. Four new Python checks
validate count/IDs, required metadata, taxonomy, original shards and asset
hashes. Initial large-font widget hit test needed an explicit scroll/animation
settle; regression corrected and rerun.

Workspace startup lost hosted cache. Restored 102 locked application packages
and 61 additional Flutter SDK-tool packages using lockfile-matched archive
SHA-256 checks; existing native SQLite host asset cache retained. No lockfile
change. Host Flutter CLI used local snapshot, disabled analytics/version
check; no device build or native Android command. Runtime is offline.

## Remaining gates

GF-P03-02/03/08 are partial until independent review, exercise-specific
illustrations and deferred device checks are complete. S09 history and P04
caller flow are later phase integrations. No release-ready claim.
