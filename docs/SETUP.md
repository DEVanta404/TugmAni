# TugmAni setup

## Prerequisites
- Node.js 20.19 or newer, or 22.12 or newer
- Flutter 3.44 or newer
- A Supabase project

Copy `backend/.env.example` to `backend/.env` and fill in the database password, backend service key, and admin seed credentials locally. Do not commit `backend/.env`.
Set `DATABASE_URL` to the Supabase transaction-mode pooler on port 6543 with `?pgbouncer=true`.
Set `DIRECT_URL` to the Supabase session-mode pooler on port 5432. Replace `[YOUR-PASSWORD]` in both URLs in `backend/.env` with the database password from Supabase, URL-encoding any special characters; do not commit the completed `.env` file.

From `backend/`:
```sh
npm install
npm run prisma:generate
```

Prisma 7 reads `DIRECT_URL` from `prisma.config.ts` for migrations and uses `DATABASE_URL` through the PostgreSQL driver adapter at runtime. `npm run build` regenerates the client before TypeScript compilation.

The linked Supabase project already has the foundation and RLS migrations applied, and its Prisma migration history has been reconciled. Check the migration state, then apply pending migrations and seed the administrator/crop catalog:
```sh
npx prisma migrate status
npm run prisma:deploy
npm run seed
```

For a fresh, empty Supabase project, run `npm run prisma:deploy` to apply all migrations, then run `npm run seed`. For another existing project whose schema was applied outside Prisma, compare the live schema with `prisma/schema.prisma` before using `prisma migrate resolve --applied` for each already-applied migration.

Configure Supabase Auth redirects for the web reset URL (local: `http://localhost:5173/reset-password`) and the mobile deep link `tugmani://reset-password`. Keep the project public key in web/mobile only; the secret key belongs in `backend/.env`. Configure custom SMTP for production.

Android release builds use the application ID `com.devanta404.tugmani`, require a dedicated release keystore, and reject non-HTTPS Supabase/API endpoints. Provide `TUGMANI_RELEASE_STORE_FILE`, `TUGMANI_RELEASE_STORE_PASSWORD`, `TUGMANI_RELEASE_KEY_ALIAS`, and `TUGMANI_RELEASE_KEY_PASSWORD` as Gradle properties or environment variables when building a release APK. Use an absolute keystore path or one relative to `mobile/android/app`; keep the keystore and credentials out of the repository. Local debug builds may continue using the Android emulator's HTTP API URL.

On the current Supabase Free plan, leaked-password protection through HaveIBeenPwned.org is unavailable. Keep the configured minimum password length and complexity requirements as compensating safeguards; revisit enabling leaked-password protection if the project moves to Pro or higher.

## Debug sync metrics harness

The mobile debug build exposes the Phase 2 metrics screen after tapping the app bar title seven times. Enable `SYNC_METRICS_HARNESS_ENABLED=true` only on a development backend; the setting defaults to `false`, and the test-only endpoints are not registered outside development. The harness creates 100 harvest records and leaves them in the database. Copy its Markdown report into `docs/evaluation/phase2-sync-metrics.md` after reviewing the run.

