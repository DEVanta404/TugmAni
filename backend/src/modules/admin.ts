import { Router } from "express";
import { z } from "zod";
import { prisma } from "../lib/prisma.js";
import { authenticate } from "../middleware/auth.js";
import { AppError } from "../middleware/errorHandler.js";
import { requireRole } from "../middleware/requireRole.js";
import { validate } from "../middleware/validate.js";

export const adminRouter = Router();
adminRouter.use(authenticate, requireRole("ADMIN"));

const verificationSchema = z.object({
  verificationStatus: z.enum(["VERIFIED", "REJECTED", "SUSPENDED"])
});

adminRouter.get("/users", async (_req, res, next) => {
  try {
    const users = await prisma.user.findMany({
      orderBy: { createdAt: "desc" },
      take: 200,
      include: { farmerProfile: true, buyerProfile: true }
    });
    res.json({ data: users });
  } catch (error) {
    next(error);
  }
});

adminRouter.patch("/users/:id/verification", validate(verificationSchema), async (req, res, next) => {
  try {
    const id = Array.isArray(req.params.id) ? req.params.id[0] : req.params.id;
    const verificationStatus = (req.body as z.infer<typeof verificationSchema>).verificationStatus;
    if (id === req.authUser!.id && verificationStatus !== "VERIFIED") {
      throw new AppError(409, "ADMIN_SELF_LOCKOUT", "Administrators cannot suspend or reject their own account");
    }
    const user = await prisma.user.findUnique({ where: { id } });
    if (!user) throw new AppError(404, "NOT_FOUND", "User not found");
    const updated = await prisma.user.update({
      where: { id },
      data: { verificationStatus }
    });
    res.json({ data: updated });
  } catch (error) {
    next(error);
  }
});

adminRouter.patch("/cooperatives/:id/verification", validate(verificationSchema), async (req, res, next) => {
  try {
    const id = Array.isArray(req.params.id) ? req.params.id[0] : req.params.id;
    const cooperative = await prisma.cooperative.findUnique({ where: { id } });
    if (!cooperative) throw new AppError(404, "NOT_FOUND", "Cooperative not found");
    const updated = await prisma.cooperative.update({
      where: { id },
      data: { verificationStatus: (req.body as z.infer<typeof verificationSchema>).verificationStatus }
    });
    res.json({ data: updated });
  } catch (error) {
    next(error);
  }
});
