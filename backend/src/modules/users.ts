import { Router } from "express";
import { z } from "zod";
import { prisma } from "../lib/prisma.js";
import { authenticate } from "../middleware/auth.js";
import { validate } from "../middleware/validate.js";

export const usersRouter = Router();
usersRouter.use(authenticate);

usersRouter.get("/", async (req, res, next) => {
  try {
    const user = req.authUser!;
    const memberships = user.role === "FARMER"
      ? await prisma.cooperativeMembership.findMany({
          where: {
            userId: user.id,
            status: { in: ["ACTIVE", "PENDING"] }
          },
          include: {
            cooperative: {
              select: { id: true, name: true, verificationStatus: true }
            }
          },
          orderBy: { updatedAt: "desc" }
        })
      : [];
    const farmerProfile = user.role === "FARMER"
      ? await prisma.farmerProfile.findUnique({ where: { userId: user.id } })
      : null;
    res.json({
      data: {
        user,
        farmerProfile,
        memberships
      }
    });
  } catch (error) {
    next(error);
  }
});

const updateProfileSchema = z.object({
  fullName: z.string().trim().min(2).max(120).optional(),
  phone: z.string().trim().max(40).nullable().optional()
}).refine((body) => Object.keys(body).length > 0, "Provide at least one profile field");

usersRouter.patch("/me", validate(updateProfileSchema), async (req, res, next) => {
  try {
    const user = await prisma.user.update({
      where: { id: req.authUser!.id },
      data: req.body as z.infer<typeof updateProfileSchema>
    });
    res.json({ data: user });
  } catch (error) {
    next(error);
  }
});
