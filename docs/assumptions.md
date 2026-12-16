# Phase 1 assumptions

- Supabase project and credentials are provisioned outside this repository.
- The seed's crop unit conversions are illustrative assumptions, not validated standards:
  - Tomato, onion: sack = 25 kg.
  - Cabbage: crate = 20 kg.
  - Eggplant: sack = 20 kg.
  - Palay: sack = 50 kg.
  Validate each conversion with the relevant cooperative before using it operationally.
- Mobile and web sign-up call the backend profile endpoint after Supabase `signUp`.
- Push delivery is intentionally disabled.
- Cooperative membership approval and admin verification workflows are foundation-level only.
