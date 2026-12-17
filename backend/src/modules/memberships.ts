import { Router } from "express";
import { z } from "zod";
import { prisma } from "../lib/prisma.js";
import { authenticate } from "../middleware/auth.js";
import { AppError } from "../middleware/errorHandler.js";
import { requireRole } from "../middleware/requireRole.js";
import { validate } from "../middleware/validate.js";

export const membershipsRouter = Router();
membershipsRouter.use(authenticate);

const requestMembershipSchema = z.object({ cooperativeId: z.uuid() });
const membershipActionSchema = z.object({ action: z.enum(["APPROVE", "REMOVE"]) });
const membershipResponseInclude = {
  cooperative: {
    select: {
      id: true,
      name: true,
      verificationStatus: true,
      regionCode: true,
      provinceCode: true,
      cityMunCode: true,
      barangayCode: true
    }
  },
  user: { select: { id: true, fullName: true, email: true, role: true } }
} as const;

membershipsRouter.get("/", async (req, res, next) => {
  try {
    const user = req.authUser!;
    const where = user.role === "ADMIN"
      ? {}
      : user.role === "COOP_MANAGER"
        ? {
            cooperative: {
              memberships: {
                some: {
                  userId: user.id,
                  membershipRole: "MANAGER" as const,
                  status: "ACTIVE" as const
                }
              }
            }
          }
        : { userId: user.id };
    const memberships = await prisma.cooperativeMembership.findMany({
      where,
      orderBy: { createdAt: "desc" },
      include: {
        cooperative: {
          select: {
            id: true,
            name: true,
            verificationStatus: true,
            regionCode: true,
            provinceCode: true,
            cityMunCode: true,
            barangayCode: true
          }
        },
        user: { select: { id: true, fullName: true, email: true, role: true } }
      }
    });
    res.json({ data: memberships });
  } catch (error) {
    next(error);
  }
});

membershipsRouter.post("/", requireRole("FARMER"), validate(requestMembershipSchema), async (req, res, next) => {
  try {
    const farmerId = req.authUser!.id;
    const { cooperativeId } = req.body as z.infer<typeof requestMembershipSchema>;
    const cooperative = await prisma.cooperative.findFirst({
      where: { id: cooperativeId, verificationStatus: "VERIFIED" },
      select: { id: true }
    });
    if (!cooperative) throw new AppError(404, "COOPERATIVE_NOT_FOUND", "Verified cooperative not found");

    const existing = await prisma.cooperativeMembership.findUnique({
      where: { cooperativeId_userId: { cooperativeId, userId: farmerId } },
      include: membershipResponseInclude
    });
    if (existing?.status === "PENDING" || existing?.status === "ACTIVE") {
      return res.status(200).json({ data: existing });
    }

    const membership = existing
      ? await prisma.cooperativeMembership.update({
          where: { id: existing.id },
          data: { status: "PENDING", membershipRole: "MEMBER", approvedBy: null, approvedAt: null },
          include: membershipResponseInclude
        })
      : await prisma.cooperativeMembership.create({
          data: { cooperativeId, userId: farmerId, membershipRole: "MEMBER", status: "PENDING" },
          include: membershipResponseInclude
        });
    res.status(201).json({ data: membership });
  } catch (error) {
    next(error);
  }
});

membershipsRouter.patch("/:id", requireRole("COOP_MANAGER"), validate(membershipActionSchema), async (req, res, next) => {
  try {
    const id = Array.isArray(req.params.id) ? req.params.id[0] : req.params.id;
    const managerId = req.authUser!.id;
    const { action } = req.body as z.infer<typeof membershipActionSchema>;
    const membership = await prisma.cooperativeMembership.findUnique({
      where: { id },
      include: { cooperative: true, user: { select: { role: true } } }
    });
    if (!membership || membership.membershipRole !== "MEMBER" || membership.user.role !== "FARMER") {
      throw new AppError(404, "MEMBERSHIP_NOT_FOUND", "Farmer membership not found");
    }

    const managerMembership = await prisma.cooperativeMembership.findFirst({
      where: {
        cooperativeId: membership.cooperativeId,
        userId: managerId,
        membershipRole: "MANAGER",
        status: "ACTIVE"
      },
      select: { id: true }
    });
    if (!managerMembership) throw new AppError(403, "FORBIDDEN", "Not a manager of this cooperative");
    if (membership.cooperative.verificationStatus !== "VERIFIED") {
      throw new AppError(409, "COOPERATIVE_NOT_VERIFIED", "Cooperative is not verified");
    }
    if (action === "APPROVE" && membership.status !== "PENDING") {
      throw new AppError(409, "INVALID_MEMBERSHIP_STATE", "Only pending memberships can be approved");
    }
    if (action === "REMOVE" && membership.status === "REMOVED") {
      throw new AppError(409, "INVALID_MEMBERSHIP_STATE", "Membership is already removed");
    }

    const updated = await prisma.cooperativeMembership.update({
      where: { id },
      data: action === "APPROVE"
        ? { status: "ACTIVE", approvedBy: managerId, approvedAt: new Date() }
        : { status: "REMOVED" },
      include: membershipResponseInclude
    });
    if (action === "APPROVE") {
      const profile = await prisma.farmerProfile.findUnique({
        where: { userId: membership.userId },
        select: { id: true }
      });
      if (profile) {
        await prisma.harvestRecord.updateMany({
          where: { farmerId: profile.id, deletedAt: null },
          data: { cooperativeId: membership.cooperativeId }
        });
      }
    }
    res.json({ data: updated });
  } catch (error) {
    next(error);
  }
});
