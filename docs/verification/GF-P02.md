# GF-P02 — Offline onboarding, profile and dashboard foundation

Date: 18 December 2026. Branch: development/fitman-foundation.
Base: 54a2a59e61f81ffc1ed40b7a93c75e3290f33adc.

## Owner direction

Proceed with GF-P02; stop Android build and native device verification.
G1 remains unaccepted, with Android acceptance deferred, not passed or
waived for release. No CI, deployment, publishing or main branch changes.

## Implemented

- S01 bootstrap reads persisted setup stage after local database initialization.
- S02 introduction/skip, progress persisted before navigation; explicit back
  from S03 returns to S02. No login or network.
- S03 requires adult confirmation only. Nickname, experience, goal, weight and
  height are optional. Validate finite positive measurements. Convert
  weight to kg and height to cm. Existing schema is unchanged: baseline
  weight saved to body_measurements; height saved as typed
  profile.height_cm app_settings value. No calculated calorie targets.
  Profile, measurement, preferences and completion saved in one transaction.
  Completion requires confirmed profile and is idempotent. Failed writes
  preserve input on screen and offer retry.
- S04 local profile greeting/goal and reactive recent completed workouts
  with explicit empty state. No fake user statistics or unavailable actions.
  Full day/week analytics, active workout resume, nutrition/water actions,
  routine start and other modules remain in later assigned phases.
- S16 preference subset: saved system/light/dark appearance, weight and length
  units; no rewriting underlying canonical measurements. Full S16 functions
  remain in P10.
- Route guards prevent bypassing setup and revisiting onboarding after
  completion. Indexed-stack Home and Profile destinations preserve state;
  Android-style back from the Profile root switches to Home in host test.
  Future Workout, Progress and Nutrition tabs hidden until implemented.
  Existing 16-screen registry unchanged.

## Host verification (actual executions)

Flutter 3.50.3 CLI snapshot, analytics disabled, local cached dependencies.

| Command | Result |
|---|---|
| flutter analyze --no-pub | exit 0, No issues found |
| flutter test --no-pub --reporter expanded | exit 0, 15/15 |
| python3 -m unittest discover -s verification -v | exit 0, 14/14 |

The six new Flutter tests add:
1. File database reopen before/after setup, minimal profile, no measurement.
2. Canonical lb/in conversions, idempotent completion, preference changes
   leave canonical values unchanged.
3. Adult confirmation, invalid measurement, injected late-write SQLite trigger
   failure rolls back profile and preferences; retry succeeds.
4. Invalid completion flag cannot bypass adult-confirmed profile requirement.
5. Widget intro skip, direct-route guard, explicit back, 200% font at 360×740,
   adult gate, scroll and minimal setup to home.
6. Widget named profile, onboarding blocked after completion, empty dashboard,
   Profile preference navigation and live dark theme, host back dispatch,
   reactive dashboard after inserting a synthetic SQLite session.

Early widget runs identified transition-animation timing and Drift cleanup in
the fake-time test harness; corrected synchronization and fixture teardown,
then the final full suite passed. Fixtures are confined to tests.

## Deferred and remaining

Android APK, actual merged manifest, native secure storage, installation,
physical/emulator offline launch/restart, Android lifecycle and accessibility
acceptance are not executed. UI widget tests are host-only; no device or
release claims. P02 host implementation can be continued; remaining P02-05
Android acceptance is deferred. Full dashboard and Settings acceptance
continue in later phases. No new dependency, database schema migration or
screen ID. No backend, ads or Play billing introduced by this batch.
