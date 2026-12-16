import { Router } from "express";
import { authenticate } from "../middleware/auth.js";
import { prisma } from "../lib/prisma.js";
export const cropsRouter = Router();
cropsRouter.use(authenticate);
cropsRouter.get("/", async (_req, res, next) => {
  try { res.json({ data: await prisma.crop.findMany({ include: { units: true } }) }); } catch (error) { next(error); }
});
