# FitMan architecture decisions — GF-P00

- Repository: gauravprajapat-23/FitMan; baseline ef3db956470476002d0e764c8f250ee73f2a7841; branch development/fitman-foundation. FitMan is the development name; GymForge_PRD.md retained as source specification. Provisional package com.gauravprajapat.fitman, final registration pending.
- Scope is 16 routes, adult general wellness, Android-first Flutter, no mandatory internet, accounts, custom backend, remote database or telemetry. Subscription and advertising later as optional SDKs.
- Drift schema version 1, reference SQL in docs/schema_v1.sql; generated typed schema from schema.drift. Private app support directory, SQLite FKs and WAL, explicit non-destructive migration policies. Partial indexes created in migration. Platform backup exclusion, secure storage and real-file migration testing still pending. No claim of database encryption.
- Canonical kg/cm/g/mL and UTC milliseconds; historical local day and offset stored. Repository domain validation and lifecycle orchestration planned in subsequent tasks.
- Seed taxonomy only, versioned/hash-checked transaction. No exercise or food records invented. Content license and reviewer/source approvals remain blocked; no catalog release until approved.
- Commercial proposals in PRD are not final. G0/G4 owner approval remains necessary. Client-only billing limitations acknowledged in planning, not accepted for production. No live SDK identifiers yet.
- Verification: Python SQLite reference tests can run here; Flutter dependency resolution, generated code, static analysis, app launch, Android manifest and APK require actual Flutter/Android tooling. Follow README and tracker.
