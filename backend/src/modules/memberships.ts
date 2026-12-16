import { Router } from "express";
import { authenticate } from "../middleware/auth.js";
export const membershipsRouter = Router();
membershipsRouter.use(authenticate);
membershipsRouter.get("/", (_req, res) => res.json({ data: [] }));
