import { Router } from "express";
import { authenticate } from "../middleware/auth.js";
import { requireRole } from "../middleware/requireRole.js";
import { prisma } from "../lib/prisma.js";
import { AppError } from "../middleware/errorHandler.js";
export const harvestsRouter = Router();
harvestsRouter.use(authenticate);

harvestsRouter.get("/", requireRole("FARMER", "COOP_MANAGER", "ADMIN"), async (req, res, next) => {
  try {
    if (req.authUser!.role === "FARMER") {
      const profile = await prisma.farmerProfile.findUnique({ where: { userId: req.authUser!.id } });
      return res.json({ data: await prisma.harvestRecord.findMany({ where: { farmerId: profile?.id, deletedAt: null } }) });
    }
    res.json({ data: [] });
  } catch (error) { next(error); }
});

harvestsRouter.get("/:id", requireRole("FARMER", "COOP_MANAGER", "ADMIN"), async (req, res, next) => {
  try {
    const id = Array.isArray(req.params.id) ? req.params.id[0] : req.params.id;
    const record = await prisma.harvestRecord.findUnique({ where: { id } });
    if (!record) throw new AppError(404, "NOT_FOUND", "Harvest record not found");
    if (req.authUser!.role === "FARMER") {
      const profile = await prisma.farmerProfile.findUnique({ where: { userId: req.authUser!.id } });
      if (record.farmerId !== profile?.id) throw new AppError(403, "FORBIDDEN", "Not your harvest record");
    }
    res.json({ data: record });
  } catch (error) { next(error); }
});

harvestsRouter.post("/", requireRole("FARMER"), (_req, res) => res.status(501).json({
  error: { code: "NOT_IMPLEMENTED", message: "Harvest CRUD is a scaffold only", details: [] }
}));
