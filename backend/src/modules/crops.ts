import { Router } from "express";
import { authenticate } from "../middleware/auth.js";
import { prisma } from "../lib/prisma.js";
export const cropsRouter = Router();
cropsRouter.use(authenticate);
cropsRouter.get("/", async (req, res, next) => {
  try {
    const updatedSince = typeof req.query.updatedSince === "string" ? new Date(req.query.updatedSince) : null;
    const where = {
      isActive: true,
      ...(updatedSince && !Number.isNaN(updatedSince.getTime()) ? { updatedAt: { gt: updatedSince } } : {})
    };
    res.json({
      data: await prisma.crop.findMany({
        where,
        include: { units: true },
        orderBy: { nameEn: "asc" }
      })
    });
  } catch (error) { next(error); }
});
