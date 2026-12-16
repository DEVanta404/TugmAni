# AD-4: Roles are database-owned

Authorization roles and verification status live in `public.users` and are never read from Supabase metadata.
