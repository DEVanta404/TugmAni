# TugmAni setup

## Prerequisites
- Node.js 20 or newer
- Flutter 3.44 or newer
- A Supabase project

Set `DATABASE_URL` to the Supabase pooler URL on port 6543 with `?pgbouncer=true`.
Set `DIRECT_URL` to direct access on port 5432.

From `backend/`:
```sh
npm install
npm run prisma:generate
npm run prisma:deploy
npm run seed
```

Configure Supabase Auth redirect URLs for web and mobile password recovery and custom SMTP for production.
