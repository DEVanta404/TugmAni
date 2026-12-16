# TugmAni setup

## Prerequisites
- Node.js 20 or newer
- Flutter 3.44 or newer
- A Supabase project

Copy `backend/.env.example` to `backend/.env` and fill in the database password, backend service key, and admin seed credentials locally. Do not commit `backend/.env`.
Set `DATABASE_URL` to the Supabase transaction-mode pooler on port 6543 with `?pgbouncer=true`.
Set `DIRECT_URL` to the Supabase session-mode pooler on port 5432. Replace `[YOUR-PASSWORD]` in both URLs in `backend/.env.example` with the database password from Supabase, URL-encoding any special characters; do not commit the completed `.env` file.

From `backend/`:
```sh
npm install
npm run prisma:generate
```

The linked Supabase project has the foundation and RLS migrations applied through Supabase. Since Prisma tracks migrations separately, once `DIRECT_URL` is configured, mark those two existing migrations as applied before deploying future changes:
```sh
npx prisma migrate resolve --applied 20261216000000_phase1_foundation
npx prisma migrate resolve --applied 20261216000001_rls
npm run prisma:deploy
npm run seed
```

For a fresh, empty Supabase project, skip `migrate resolve`, run `npm run prisma:deploy` to apply both migrations, then run `npm run seed`.

Configure Supabase Auth redirect URLs for web and mobile password recovery and custom SMTP for production.
