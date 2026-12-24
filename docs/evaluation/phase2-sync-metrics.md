# Phase 2 Sync Metrics Run

Status: **Not yet executed**.

The debug-only mobile harness runs this measurement against the configured
backend using the normal `SyncEngine`. It creates 100 records, syncs them,
applies 5 edits and 3 deletes, and induces 2 stale-version conflicts using the
opt-in, development-only metrics endpoint. The endpoint also returns counts from
a PostgreSQL query scoped to the authenticated farmer and generated record IDs.

No measured values are filled in until a developer runs the harness against an
isolated development backend. The generated Markdown report is copied
from the harness and can replace this template.

## Report fields

- Records created in Drift
- PostgreSQL records synced
- Applied operations and success rate
- Duplicate sync responses and duplicate PostgreSQL IDs
- Conflicts detected
- Retries used (additional item submissions beyond the 110 planned operations)
- Average and maximum sync duration from `sync_log`
- PostgreSQL tombstones and row-version range
