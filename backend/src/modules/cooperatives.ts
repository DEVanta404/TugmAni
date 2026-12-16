import { Router } from "express";
import { z } from "zod";
import { prisma } from "../lib/prisma.js";
import { authenticate } from "../middleware/auth.js";
import { requireRole } from "../middleware/requireRole.js";
import { validate } from "../middleware/validate.js";

export const cooperativesRouter = Router();
cooperativesRouter.use(authenticate);

const createCooperativeSchema = z.object({
  name: z.string().trim().min(2).max(160),
  cdaRegistrationNo: z.string().trim().min(1).max(80).optional(),
  regionCode: z.string().trim().max(20).optional(),
  provinceCode: z.string().trim().max(20).optional(),
  cityMunCode: z.string().trim().max(20).optional(),
  barangayCode: z.string().trim().max(20).optional()
});

const publicCooperativeSelect = {
  id: true,
  name: true,
  verificationStatus: true,
  regionCode: true,
  provinceCode: true,
  cityMunCode: true,
  barangayCode: true,
  createdAt: true
} as const;

cooperativesRouter.get("/", async (req, res, next) => {
  try {
    const user = req.authUser!;
    const where = user.role === "ADMIN"
      ? {}
      : user.role === "COOP_MANAGER"
        ? {
            OR: [
              { verificationStatus: "VERIFIED" as const },
              {
                memberships: {
                  some: {
                    userId: user.id,
                    membershipRole: "MANAGER" as const,
                    status: "ACTIVE" as const
                  }
                }
              }
            ]
          }
        : { verificationStatus: "VERIFIED" as const };
    const cooperatives = await prisma.cooperative.findMany({
      where,
      orderBy: { name: "asc" },
      select: user.role === "ADMIN"
        ? undefined
        : publicCooperativeSelect
    });
    res.json({ data: cooperatives });
  } catch (error) {
    next(error);
  }
});

cooperativesRouter.post("/", requireRole("COOP_MANAGER"), validate(createCooperativeSchema), async (req, res, next) => {
  try {
    const managerId = req.authUser!.id;
    const input = req.body as z.infer<typeof createCooperativeSchema>;
    const cooperative = await prisma.$transaction(async (tx) => {
      const created = await tx.cooperative.create({ data: input });
      await tx.cooperativeMembership.create({
        data: {
          cooperativeId: created.id,
          userId: managerId,
          membershipRole: "MANAGER",
          status: "ACTIVE",
          approvedBy: managerId,
          approvedAt: new Date()
        }
      });
      return created;
    });
    res.status(201).json({ data: cooperative });
  } catch (error) {
    next(error);
  }
});
