import { Router } from "express";
import { authenticate } from "../middleware/auth.js";
import { prisma } from "../lib/prisma.js";
export const cooperativesRouter = Router();
cooperativesRouter.use(authenticate);
cooperativesRouter.get("/", async (_req, res, next) => {
  try { res.json({ data: await prisma.cooperative.findMany() }); } catch (error) { next(error); }
});
