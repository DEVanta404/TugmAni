# TugmAni architecture

```text
Flutter / React
  | Supabase SDK: auth only
  v
Supabase Auth
  |
  v
Express API (/api/v1)
  | privileged Prisma connection
  v
Supabase PostgreSQL

Drift SQLite (mobile cache) --> local only
FCM (future) --> delivery only
```
