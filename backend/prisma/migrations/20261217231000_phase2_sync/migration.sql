CREATE INDEX IF NOT EXISTS "harvest_records_farmer_id_updated_at_id_idx"
ON "harvest_records" ("farmer_id", "updated_at", "id");

ALTER TABLE "harvest_records"
ADD COLUMN IF NOT EXISTS "last_change_hash" TEXT;
