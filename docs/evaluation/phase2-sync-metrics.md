# Phase 2 Sync Metrics Run

Status: **Not yet executed**.

The 100-record reconnect-and-sync run could not be performed in this environment because it requires:

1. A live PostgreSQL test database.
2. A running backend with Supabase-authenticated test users.
3. A usable Android emulator or device with controllable network state.

No fabricated success, conflict, retry, or duplicate numbers are reported.

## Required final method

- Create 100 harvest records while offline.
- Create 5 additional edits and 3 deletes.
- Force 2 server conflicts.
- Reconnect and run the sync engine.
- Capture `sync_log` rows.
- Query PostgreSQL for:
  - records created,
  - synced records,
  - duplicate PostgreSQL IDs,
  - tombstones,
  - row versions,
  - conflict records.

## Required final report fields

- Records created
- Synced
- Success rate
- Duplicate PostgreSQL records
- Conflicts detected
- Average sync duration
- Maximum sync duration
- Retries used
