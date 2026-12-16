import { Router } from "express";
import { authenticate } from "../middleware/auth.js";
import { prisma } from "../lib/prisma.js";
import { AppError } from "../middleware/errorHandler.js";
export const notificationsRouter = Router();
notificationsRouter.use(authenticate);

notificationsRouter.get("/", async (req, res, next) => {
  try { res.json({ data: await prisma.notification.findMany({ where: { userId: req.authUser!.id }, orderBy: { createdAt: "desc" } }) }); } catch (error) { next(error); }
});
notificationsRouter.patch("/:id/read", async (req, res, next) => {
  try {
    const notification = await prisma.notification.findUnique({ where: { id: req.params.id } });
    if (!notification || notification.userId !== req.authUser!.id) throw new AppError(404, "NOT_FOUND", "Notification not found");
    res.json({ data: await prisma.notification.update({ where: { id: notification.id }, data: { readAt: new Date() } }) });
  } catch (error) { next(error); }
});
notificationsRouter.patch("/read-all", async (req, res, next) => {
  try { await prisma.notification.updateMany({ where: { userId: req.authUser!.id, readAt: null }, data: { readAt: new Date() } }); res.json({ data: { updated: true } }); } catch (error) { next(error); }
});
