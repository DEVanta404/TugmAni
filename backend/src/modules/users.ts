import { Router } from "express";
import { z } from "zod";
import { prisma } from "../lib/prisma.js";
import { authenticate } from "../middleware/auth.js";
import { validate } from "../middleware/validate.js";

export const usersRouter = Router();
usersRouter.use(authenticate);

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
