# Phase 2 Offline Harvest Sync

## Push

`POST /api/v1/harvests/sync`

- Accepts at most 50 UUID-addressed changes per request.
- Every change is processed in an independent Prisma transaction.
- `upsert` creates a record at `baseVersion = 0` and updates records at the current server version.
- `delete` performs a soft delete.
- Each applied change may store `last_change_hash`; replayed updates/deletes are treated as duplicates before stale-version conflict logic.
- Server-derived values include ownership, cooperative membership, and kilogram quantity.

### Per-item status

| Status | Meaning |
|---|---|
| `applied` | Change was applied and `rowVersion` increased |
| `duplicate` | Existing record or tombstone is replayed without another increment |
| `conflict` | Local base version is stale; `serverRecord` is returned |
| `rejected` | Validation or ownership rejection |

## Pull

`GET /api/v1/harvests/changes?cursor=<opaque>&limit=100`

Results are owned by the authenticated farmer, include soft-deleted tombstones, and are ordered by `(updated_at, id)`. The opaque cursor is stable and page-relative.

## Mobile status machine

`PENDING -> SYNCHRONIZING -> SYNCED | FAILED | CONFLICT`

Stale `SYNCHRONIZING` rows are reset to `PENDING` during startup. Outbox writes remain in Drift until the sync engine receives a definitive server result.

## Retry assumptions

- Network and HTTP 5xx/timeout/429 failures are retryable.
- HTTP 422 and 403 responses are permanent for the submitted item.
- Backoff policy is 30 seconds, 2 minutes, 10 minutes, 1 hour, capped; maximum attempts is 8.
- Android WorkManager schedules a network-constrained periodic fallback with a 15-minute minimum interval. The operating system controls execution timing, so connectivity and app resume triggers remain the more immediate opportunities to sync; background execution is not guaranteed.

## Sequence

```text
Mobile -> /health
Mobile -> POST /api/v1/harvests/sync
Server -> per-item applied/duplicate/conflict/rejected
Mobile -> Drift transaction (apply results)
Mobile -> GET /api/v1/harvests/changes
Mobile -> Drift merge
Mobile -> GET /api/v1/crops?updatedSince=...
```
