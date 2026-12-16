import { UserRole, VerificationStatus } from "../src/generated/prisma/client.js";
import { createPrismaClient } from "../src/lib/createPrismaClient.js";
import { createClient } from "@supabase/supabase-js";
import type { User as SupabaseUser } from "@supabase/supabase-js";
import { env } from "../src/config/env.js";

const prisma = createPrismaClient();

async function main() {
  const adminEmail = env.ADMIN_EMAIL;
  const adminPassword = env.ADMIN_PASSWORD;
  if (!adminEmail || !adminPassword) throw new Error("ADMIN_EMAIL and ADMIN_PASSWORD are required");
  const supabase = createClient(env.SUPABASE_URL, env.SUPABASE_SERVICE_ROLE_KEY);
  let authUser: SupabaseUser | null = null;
  for (let page = 1; authUser === null; page += 1) {
    const perPage = 1000;
    const { data, error } = await supabase.auth.admin.listUsers({ page, perPage });
    if (error) throw error;
    authUser = data.users.find((candidate) => candidate.email?.toLowerCase() === adminEmail.toLowerCase()) ?? null;
    if (authUser === null && data.users.length < perPage) break;
  }
  if (!authUser) {
    const { data, error } = await supabase.auth.admin.createUser({
      email: adminEmail,
      password: adminPassword,
      email_confirm: true,
      app_metadata: { provider: "email" }
    });
    if (error) throw error;
    authUser = data.user;
  }

  await prisma.user.upsert({
    where: { id: authUser.id },
    update: { email: adminEmail, role: UserRole.ADMIN, verificationStatus: VerificationStatus.VERIFIED },
    create: { id: authUser.id, email: adminEmail, fullName: "System Administrator", role: UserRole.ADMIN, verificationStatus: VerificationStatus.VERIFIED }
  });

  const crops = [
    { nameEn: "Tomato", nameFil: "Kamatis", category: "fruit vegetable", unitName: "sack", kgPerUnit: 25 },
    { nameEn: "Onion", nameFil: "Sibuyas", category: "bulb", unitName: "sack", kgPerUnit: 25 },
    { nameEn: "Cabbage", nameFil: "Repolyo", category: "leafy", unitName: "crate", kgPerUnit: 20 },
    { nameEn: "Eggplant", nameFil: "Talong", category: "fruit vegetable", unitName: "sack", kgPerUnit: 20 },
    { nameEn: "Rice", nameFil: "Palay", category: "grain", unitName: "sack", kgPerUnit: 50 }
  ];
  for (const cropSeed of crops) {
    const crop = await prisma.crop.upsert({
      where: { nameEn: cropSeed.nameEn },
      update: { nameFil: cropSeed.nameFil, category: cropSeed.category },
      create: { nameEn: cropSeed.nameEn, nameFil: cropSeed.nameFil, category: cropSeed.category }
    });
    await prisma.cropUnitConversion.upsert({
      where: { cropId_unitName: { cropId: crop.id, unitName: cropSeed.unitName } },
      update: { kgPerUnit: cropSeed.kgPerUnit },
      create: { cropId: crop.id, unitName: cropSeed.unitName, kgPerUnit: cropSeed.kgPerUnit }
    });
  }

  const demoEnabled = process.env.SEED_DEMO_DATA === "true";
  if (demoEnabled) {
    console.warn("Demo data is clearly non-production sample data.");
  }
}

main().finally(() => prisma.$disconnect());
