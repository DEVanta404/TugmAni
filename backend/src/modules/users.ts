import { Router } from "express";
import { authenticate } from "../middleware/auth.js";
export const usersRouter = Router();
usersRouter.use(authenticate);
usersRouter.patch("/me", (req, res) => res.json({ data: req.authUser }));
