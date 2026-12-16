# Authentication flow

1. Client calls Supabase `signUp`.
2. Client sends the Supabase user ID and consented profile details to `POST /api/v1/auth/register-profile`.
3. Express verifies the bearer token and creates the app profile transactionally.
4. Protected requests verify the token and load the app user row.
5. Logout calls Supabase `signOut()` locally.
