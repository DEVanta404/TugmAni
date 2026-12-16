import { PrismaClient, UserRole, VerificationStatus, BuyerType } from "@prisma/client";
import { createClient } from "@supabase/supabase-js";

const prisma = new PrismaClient();

async function main() {
  const adminEmail = process.env.ADMIN_EMAIL;
  const adminPassword = process.env.ADMIN_PASSWORD;
  if (!adminEmail || !adminPassword) throw new Error("ADMIN_EMAIL and ADMIN_PASSWORD are required");
  const supabase = createClient(process.env.SUPABASE_URL!, process.env.SUPABASE_SERVICE_ROLE_KEY!);
  const { data, error } = await supabase.auth.admin.createUser({
    email: adminEmail,
    password: adminPassword,
    email_confirm: true,
    app_metadata: { provider: "email" }
  });
  if (error) throw error;
  await prisma.user.upsert({
    where: { id: data.user.id },
    update: { email: adminEmail, role: UserRole.ADMIN, verificationStatus: VerificationStatus.VERIFIED },
    create: { id: data.user.id, email: adminEmail, fullName: "System Administrator", role: UserRole.ADMIN, verificationStatus: VerificationStatus.VERIFIED }
  });

  const crops = [
    ["Tomato", "Kamatis", "fruit vegetable"],
    ["Onion", "Sibuyas", "bulb"],
    ["Cabbage", "Repollos", "leafy"],
    ["Eggplant", "Talong", "fruit vegetable"],
    ["Rice", "Bigas", "grain"]
  ];
  for (const [nameEn, nameFil, category] of crops) {
    await prisma.crop.upsert({
      where: { nameEn },
      update: {},
      create: { nameEn, nameFil, category }
    });
  }

  const demoEnabled = process.env.SEED_DEMO_DATA === "true";
  if (demoEnabled) {
    console.warn("Demo data is clearly non-production sample data.");
  }
}

main().finally(() => prisma.$disconnect());
