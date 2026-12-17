# Known Limitations

The following items remain outside or incomplete in this pass:

- WorkManager periodic task scheduling is deferred.
- Riverpod feature-provider/repository refactor is deferred. The existing phase app retains its working StatefulWidget/workbench structure because replacing it would be a broad refactor beyond sync correctness.
- Full offline profile and membership cache is not implemented; a cached application profile enables offline farmer entry, but memberships and cooperative workflows still require network refresh.
- A live migration rollback drill was not performed.
- HTTPS-only release enforcement and final APK secret scanning remain scheduled before release.
- The real PostgreSQL replay tests are present and run in CI with PostgreSQL, but were skipped locally because no test PostgreSQL URL was available.
- Emulator/device conflict-screen and expired-token cold-start verification remains pending.
- The 100-record metrics run remains pending a usable emulator/device and live PostgreSQL environment.
- Quick-win unit selector, harvest history filters, and dashboard metrics remain deferred until A-C pass verification is complete.
