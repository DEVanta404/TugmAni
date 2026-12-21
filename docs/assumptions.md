# Phase 1 assumptions

- Supabase project and credentials are provisioned outside this repository.
- The seed's crop unit conversions are illustrative assumptions, not validated standards:
  - Tomato, onion: sack = 25 kg.
  - Cabbage: crate = 20 kg.
  - Eggplant: sack = 20 kg.
  - Palay: sack = 50 kg.
  Validate each conversion with the relevant cooperative before using it operationally.
- Farmer accounts are auto-verified on registration; cooperative managers and buyers require administrator verification.
- A verified cooperative manager creates a pending cooperative and is assigned its active manager membership.
- Farmers can request membership in verified cooperatives; an active cooperative manager approves or removes farmer memberships.
- Farmers can create, update, and soft-delete their own harvest records. Managers and administrators have read access within their authorized scope.
- Mobile and web sign-up call the backend profile endpoint after Supabase `signUp`.
- Push delivery is intentionally disabled.
- Buyer inquiries and marketplace matching are not included in Phase 1.
- Farmer harvest records and crop metadata are cached in Drift, and harvest writes use the offline sync outbox. Cooperative and membership workflows still require a network connection; Android periodic sync is best-effort and operating-system scheduled.
