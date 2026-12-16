import { Router } from "express";
import { z } from "zod";
import { prisma } from "../lib/prisma.js";
import { authenticate } from "../middleware/auth.js";
import { AppError } from "../middleware/errorHandler.js";
import { validate } from "../middleware/validate.js";

export const authRouter = Router();

const registerSchema = z.object({
  authUserId: z.uuid(),
  email: z.email(),
  fullName: z.string().min(2),
  phone: z.string().optional(),
  role: z.enum(["FARMER", "COOP_MANAGER", "BUYER"]),
  consent: z.literal(true),
  profile: z.object({
    farmName: z.string().optional(),
    businessName: z.string().optional(),
    buyerType: z.enum(["RESTAURANT", "WHOLESALER", "RETAILER", "PUBLIC_MARKET", "LGU_PROGRAM", "OTHER"]).optional()
  }).optional()
});

authRouter.post("/register-profile", authenticate, validate(registerSchema), async (req, res, next) => {
  try {
    const body = req.body as z.infer<typeof registerSchema>;
    if (req.authUser!.id !== body.authUserId) throw new AppError(403, "USER_MISMATCH", "Cannot create another user's profile");
    const existing = await prisma.user.findUnique({ where: { id: body.authUserId } });
    if (existing) throw new AppError(409, "PROFILE_EXISTS", "Profile already exists");
    const verificationStatus = body.role === "FARMER" ? "VERIFIED" : "PENDING";
    const user = await prisma.$transaction(async (tx) => {
      const created = await tx.user.create({
        data: {
          id: body.authUserId,
          email: body.email,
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
            businessName: body.profile?.businessName ?? "Unnamed business",
            buyerType: body.profile?.buyerType ?? "OTHER"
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
