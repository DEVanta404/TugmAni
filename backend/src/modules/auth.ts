import { Router } from "express";
import { z } from "zod";
import { prisma } from "../lib/prisma.js";
import { authenticate, authenticateToken } from "../middleware/auth.js";
import { AppError } from "../middleware/errorHandler.js";
import { validate } from "../middleware/validate.js";

export const authRouter = Router();

const registrationFields = {
  fullName: z.string().min(2),
  phone: z.string().optional(),
  consent: z.literal(true)
};
const buyerTypeSchema = z.enum(["RESTAURANT", "WHOLESALER", "RETAILER", "PUBLIC_MARKET", "LGU_PROGRAM", "OTHER"]);
const registerSchema = z.discriminatedUnion("role", [
  z.object({
    ...registrationFields,
    role: z.literal("FARMER"),
    profile: z.object({ farmName: z.string().optional() }).optional()
  }),
  z.object({
    ...registrationFields,
    role: z.literal("COOP_MANAGER")
  }),
  z.object({
    ...registrationFields,
    role: z.literal("BUYER"),
    profile: z.object({
      businessName: z.string().min(1),
      buyerType: buyerTypeSchema
    })
  })
]);

authRouter.post("/register-profile", authenticateToken, validate(registerSchema), async (req, res, next) => {
  try {
    const body = req.body as z.infer<typeof registerSchema>;
    const authUser = req.supabaseUser!;
    const email = authUser.email;
    if (!email) throw new AppError(422, "EMAIL_REQUIRED", "An email address is required to register");
    const existing = await prisma.user.findUnique({ where: { id: authUser.id } });
    if (existing) throw new AppError(409, "PROFILE_EXISTS", "Profile already exists");
    const verificationStatus = body.role === "FARMER" ? "VERIFIED" : "PENDING";
    const user = await prisma.$transaction(async (tx) => {
      const created = await tx.user.create({
        data: {
          id: authUser.id,
          email,
          fullName: body.fullName,
          phone: body.phone,
          role: body.role,
          verificationStatus,
          dataPrivacyConsentAt: new Date()
        }
      });
      if (body.role === "FARMER") {
        await tx.farmerProfile.create({ data: { userId: created.id, farmName: body.profile?.farmName } });
      }
      if (body.role === "BUYER") {
        await tx.buyerProfile.create({
          data: {
            userId: created.id,
            businessName: body.profile.businessName,
            buyerType: body.profile.buyerType
          }
        });
      }
      return created;
    });
    res.status(201).json({ data: user });
  } catch (error) {
    next(error);
  }
});

authRouter.get("/me", authenticate, (req, res) => res.json({ data: req.authUser }));
