# TugmAni

TugmAni is a monorepo for a Philippine agricultural supply-chain foundation.

## Project layout
- `backend/` - Express, Prisma, Zod, Supabase Auth verification
- `web/` - React, Vite, TypeScript, Tailwind CSS
- `mobile/` - Flutter, Drift, Supabase Auth
- `docs/` - architecture and operational documentation
- `ml-service/` - placeholder only

## Local setup
1. Create a Supabase project and obtain its URL, anon key, service-role key, pooler URL, and direct URL.
2. Copy `backend/.env.example` to `backend/.env` and fill all values. Never copy the service-role key into a client environment.
3. Copy `web/.env.example` to `web/.env.local`. Set only public URL and anon-key values.
4. Run `npm install`, `npm run prisma:generate`, and `npm run prisma:deploy` in `backend/`.
5. Run `npm run dev` in `backend/`.
6. Run `npm install && npm run dev` in `web/`.
7. Run `flutter pub get && flutter run` in `mobile/`.

## Security
- Express is the only application-data gateway.
- Web and mobile use Supabase only for authentication.
- RLS is enabled on every public table with no permissive public policies.

See `docs/SETUP.md` and `docs/decisions/`.