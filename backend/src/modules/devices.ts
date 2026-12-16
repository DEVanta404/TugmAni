import { Router } from "express";
import { z } from "zod";
import { authenticate } from "../middleware/auth.js";
import { validate } from "../middleware/validate.js";
import { prisma } from "../lib/prisma.js";
import { AppError } from "../middleware/errorHandler.js";
export const devicesRouter = Router();
devicesRouter.use(authenticate);

const deviceSchema = z.object({ token: z.string().min(1), platform: z.enum(["ANDROID", "IOS", "WEB"]) });
devicesRouter.post("/", validate(deviceSchema), async (req, res, next) => {
  try {
    const body = req.body as z.infer<typeof deviceSchema>;
    const device = await prisma.deviceToken.upsert({
      where: { userId_token: { userId: req.authUser!.id, token: body.token } },
      update: { platform: body.platform, isActive: true, lastSeenAt: new Date() },
      create: { userId: req.authUser!.id, token: body.token, platform: body.platform }
    });
    res.status(201).json({ data: device });
  } catch (error) { next(error); }
});
devicesRouter.delete("/:id", async (req, res, next) => {
  try {
    const device = await prisma.deviceToken.findUnique({ where: { id: req.params.id } });
    if (!device || device.userId !== req.authUser!.id) throw new AppError(404, "NOT_FOUND", "Device token not found");
    await prisma.deviceToken.delete({ where: { id: device.id } });
    res.status(204).send();
  } catch (error) { next(error); }
});
