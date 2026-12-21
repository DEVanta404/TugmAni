# Known Limitations

The following items remain outside or incomplete in this pass:

- Android WorkManager periodic harvest sync is configured at a 15-minute minimum interval with a network constraint; actual execution remains best-effort and has not been validated on a physical device.
- Riverpod feature-provider/repository refactor is deferred. The existing phase app retains its working StatefulWidget/workbench structure because replacing it would be a broad refactor beyond sync correctness.
- Full offline profile and membership cache is not implemented; a cached application profile enables offline farmer entry, but memberships and cooperative workflows still require network refresh.
- A live migration rollback drill was not performed.
- Release builds reject non-HTTPS Supabase/API endpoints, require a dedicated release keystore, and CI scans the generated APK as well as repository sources and history. Production signing with the team's actual keystore and release artifact review remain required before publishing.
- The real PostgreSQL replay tests are present and run in CI with PostgreSQL, but were skipped locally because no test PostgreSQL URL was available.
- Emulator/device conflict-screen and expired-token cold-start verification remains pending.
- The 100-record metrics run remains pending a usable emulator/device and live PostgreSQL environment.
- Quick-win unit selector, harvest history filters, and dashboard metrics remain deferred until A-C pass verification is complete.
