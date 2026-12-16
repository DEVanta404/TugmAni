-- CreateSchema
CREATE SCHEMA IF NOT EXISTS "public";

-- CreateEnum
CREATE TYPE "UserRole" AS ENUM ('FARMER', 'COOP_MANAGER', 'BUYER', 'ADMIN');

-- CreateEnum
CREATE TYPE "VerificationStatus" AS ENUM ('PENDING', 'VERIFIED', 'REJECTED', 'SUSPENDED');

-- CreateEnum
CREATE TYPE "MembershipRole" AS ENUM ('MEMBER', 'MANAGER');

-- CreateEnum
CREATE TYPE "MembershipStatus" AS ENUM ('PENDING', 'ACTIVE', 'REMOVED');

-- CreateEnum
CREATE TYPE "CropCondition" AS ENUM ('EXCELLENT', 'GOOD', 'FAIR', 'POOR');

-- CreateEnum
CREATE TYPE "BuyerType" AS ENUM ('RESTAURANT', 'WHOLESALER', 'RETAILER', 'PUBLIC_MARKET', 'LGU_PROGRAM', 'OTHER');

-- CreateEnum
CREATE TYPE "NotificationType" AS ENUM ('SYSTEM_ANNOUNCEMENT', 'ACCOUNT_VERIFIED', 'MEMBERSHIP_UPDATE', 'HARVEST_SYNC', 'SPOILAGE_ALERT', 'BUYER_INQUIRY', 'INQUIRY_RESPONSE', 'FORECAST_UPDATE');

-- CreateEnum
CREATE TYPE "DevicePlatform" AS ENUM ('ANDROID', 'IOS', 'WEB');

-- CreateTable
CREATE TABLE "users" (
    "id" UUID NOT NULL,
    "email" TEXT NOT NULL,
    "full_name" TEXT NOT NULL,
    "phone" TEXT,
    "role" "UserRole" NOT NULL,
    "verification_status" "VerificationStatus" NOT NULL DEFAULT 'PENDING',
    "preferred_locale" TEXT NOT NULL DEFAULT 'en',
    "avatar_path" TEXT,
    "data_privacy_consent_at" TIMESTAMPTZ,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ NOT NULL,

    CONSTRAINT "users_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "farmer_profiles" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "farm_name" TEXT,
    "farm_size_ha" DECIMAL(8,2),
    "region_code" TEXT,
    "province_code" TEXT,
    "city_mun_code" TEXT,
    "barangay_code" TEXT,
    "latitude" DECIMAL(9,6),
    "longitude" DECIMAL(9,6),
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ NOT NULL,

    CONSTRAINT "farmer_profiles_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "buyer_profiles" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "business_name" TEXT NOT NULL,
    "buyer_type" "BuyerType" NOT NULL,
    "business_permit_no" TEXT,
    "region_code" TEXT,
    "province_code" TEXT,
    "city_mun_code" TEXT,
    "barangay_code" TEXT,
    "latitude" DECIMAL(9,6),
    "longitude" DECIMAL(9,6),
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ NOT NULL,

    CONSTRAINT "buyer_profiles_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "cooperatives" (
    "id" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "cda_registration_no" TEXT,
    "verification_status" "VerificationStatus" NOT NULL DEFAULT 'PENDING',
    "region_code" TEXT,
    "province_code" TEXT,
    "city_mun_code" TEXT,
    "barangay_code" TEXT,
    "latitude" DECIMAL(9,6),
    "longitude" DECIMAL(9,6),
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ NOT NULL,

    CONSTRAINT "cooperatives_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "cooperative_memberships" (
    "id" UUID NOT NULL,
    "cooperative_id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "membership_role" "MembershipRole" NOT NULL DEFAULT 'MEMBER',
    "status" "MembershipStatus" NOT NULL DEFAULT 'PENDING',
    "approved_by" UUID,
    "approved_at" TIMESTAMPTZ,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ NOT NULL,

    CONSTRAINT "cooperative_memberships_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "crop_catalog" (
    "id" UUID NOT NULL,
    "name_en" TEXT NOT NULL,
    "name_fil" TEXT,
    "category" TEXT NOT NULL,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ NOT NULL,

    CONSTRAINT "crop_catalog_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "crop_unit_conversions" (
    "id" UUID NOT NULL,
    "crop_id" UUID NOT NULL,
    "unit_name" TEXT NOT NULL,
    "kg_per_unit" DECIMAL(8,2) NOT NULL,

    CONSTRAINT "crop_unit_conversions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "harvest_records" (
    "id" UUID NOT NULL,
    "farmer_id" UUID NOT NULL,
    "cooperative_id" UUID,
    "crop_id" UUID NOT NULL,
    "quantity_kg" DECIMAL(10,2) NOT NULL,
    "entered_quantity" DECIMAL(10,2),
    "entered_unit" TEXT,
    "harvested_at" TIMESTAMPTZ NOT NULL,
    "available_from" TIMESTAMPTZ,
    "condition" "CropCondition" NOT NULL,
    "remarks" TEXT,
    "client_created_at" TIMESTAMPTZ NOT NULL,
    "client_updated_at" TIMESTAMPTZ NOT NULL,
    "server_received_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "row_version" INTEGER NOT NULL DEFAULT 1,
    "deleted_at" TIMESTAMPTZ,
    "created_by" UUID,
    "updated_at" TIMESTAMPTZ NOT NULL,

    CONSTRAINT "harvest_records_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "notifications" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "type" "NotificationType" NOT NULL,
    "title" TEXT NOT NULL,
    "body" TEXT NOT NULL,
    "payload" JSONB,
    "locale" TEXT,
    "read_at" TIMESTAMPTZ,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "notifications_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "device_tokens" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "token" TEXT NOT NULL,
    "platform" "DevicePlatform" NOT NULL,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "last_seen_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "device_tokens_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "users_email_key" ON "users"("email");

-- CreateIndex
CREATE UNIQUE INDEX "farmer_profiles_user_id_key" ON "farmer_profiles"("user_id");

-- CreateIndex
CREATE UNIQUE INDEX "buyer_profiles_user_id_key" ON "buyer_profiles"("user_id");

-- CreateIndex
CREATE UNIQUE INDEX "cooperatives_cda_registration_no_key" ON "cooperatives"("cda_registration_no");

-- CreateIndex
CREATE INDEX "cooperative_memberships_user_id_idx" ON "cooperative_memberships"("user_id");

-- CreateIndex
CREATE UNIQUE INDEX "cooperative_memberships_cooperative_id_user_id_key" ON "cooperative_memberships"("cooperative_id", "user_id");

-- CreateIndex
CREATE UNIQUE INDEX "crop_catalog_name_en_key" ON "crop_catalog"("name_en");

-- CreateIndex
CREATE UNIQUE INDEX "crop_unit_conversions_crop_id_unit_name_key" ON "crop_unit_conversions"("crop_id", "unit_name");

-- CreateIndex
CREATE INDEX "harvest_records_farmer_id_harvested_at_idx" ON "harvest_records"("farmer_id", "harvested_at");

-- CreateIndex
CREATE INDEX "harvest_records_cooperative_id_crop_id_idx" ON "harvest_records"("cooperative_id", "crop_id");

-- CreateIndex
CREATE INDEX "notifications_user_id_read_at_idx" ON "notifications"("user_id", "read_at");

-- CreateIndex
CREATE UNIQUE INDEX "device_tokens_user_id_token_key" ON "device_tokens"("user_id", "token");

-- AddForeignKey
ALTER TABLE "farmer_profiles" ADD CONSTRAINT "farmer_profiles_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "buyer_profiles" ADD CONSTRAINT "buyer_profiles_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "cooperative_memberships" ADD CONSTRAINT "cooperative_memberships_cooperative_id_fkey" FOREIGN KEY ("cooperative_id") REFERENCES "cooperatives"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "cooperative_memberships" ADD CONSTRAINT "cooperative_memberships_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "crop_unit_conversions" ADD CONSTRAINT "crop_unit_conversions_crop_id_fkey" FOREIGN KEY ("crop_id") REFERENCES "crop_catalog"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "harvest_records" ADD CONSTRAINT "harvest_records_farmer_id_fkey" FOREIGN KEY ("farmer_id") REFERENCES "farmer_profiles"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "harvest_records" ADD CONSTRAINT "harvest_records_cooperative_id_fkey" FOREIGN KEY ("cooperative_id") REFERENCES "cooperatives"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "harvest_records" ADD CONSTRAINT "harvest_records_crop_id_fkey" FOREIGN KEY ("crop_id") REFERENCES "crop_catalog"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notifications" ADD CONSTRAINT "notifications_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "device_tokens" ADD CONSTRAINT "device_tokens_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

