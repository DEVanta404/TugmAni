# TugmAni ERD summary

- `users` has optional `farmer_profiles` or `buyer_profiles`.
- `cooperatives` has many `cooperative_memberships` and `harvest_records`.
- `users` belongs to cooperatives through `cooperative_memberships`.
- `crop_catalog` has many `crop_unit_conversions` and `harvest_records`.
- `farmer_profiles` has many `harvest_records`.
- `users` has many `notifications` and `device_tokens`.

The Prisma schema in `backend/prisma/schema.prisma` is the executable source for relationships and column mappings.
