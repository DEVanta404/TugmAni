import { randomUUID } from "node:crypto";
import { Prisma } from "../generated/prisma/client.js";
import { Router } from "express";
import { z } from "zod";
import { prisma } from "../lib/prisma.js";
import { authenticate } from "../middleware/auth.js";
import { AppError } from "../middleware/errorHandler.js";
import { requireRole } from "../middleware/requireRole.js";
import { validate } from "../middleware/validate.js";

export const harvestsRouter = Router();
harvestsRouter.use(authenticate);

const createHarvestSchema = z.object({
  id: z.uuid().optional(),
  cropId: z.uuid(),
  cooperativeId: z.uuid().nullable().optional(),
  quantityKg: z.number().positive().max(99_999_999.99).optional(),
  enteredQuantity: z.number().positive().max(99_999_999.99).optional(),
  enteredUnit: z.string().trim().min(1).max(64).optional(),
  harvestedAt: z.iso.datetime(),
  availableFrom: z.iso.datetime().nullable().optional(),
  condition: z.enum(["EXCELLENT", "GOOD", "FAIR", "POOR"]),
  remarks: z.string().max(2000).nullable().optional(),
  clientCreatedAt: z.iso.datetime().optional(),
  clientUpdatedAt: z.iso.datetime().optional()
}).superRefine((body, context) => {
  const hasEnteredQuantity = body.enteredQuantity !== undefined;
  const hasEnteredUnit = body.enteredUnit !== undefined;
  if (hasEnteredQuantity !== hasEnteredUnit) {
    context.addIssue({ code: "custom", message: "enteredQuantity and enteredUnit must be provided together" });
  }
  if (body.quantityKg === undefined && !hasEnteredQuantity) {
    context.addIssue({ code: "custom", message: "Provide quantityKg or an entered quantity and unit" });
  }
  if (body.quantityKg !== undefined && hasEnteredQuantity) {
    context.addIssue({ code: "custom", message: "Provide quantityKg or an entered quantity and unit, not both" });
  }
});

const updateHarvestSchema = z.object({
  rowVersion: z.number().int().positive(),
  cropId: z.uuid().optional(),
  cooperativeId: z.uuid().nullable().optional(),
  quantityKg: z.number().positive().max(99_999_999.99).optional(),
  enteredQuantity: z.number().positive().max(99_999_999.99).optional(),
  enteredUnit: z.string().trim().min(1).max(64).optional(),
  harvestedAt: z.iso.datetime().optional(),
  availableFrom: z.iso.datetime().nullable().optional(),
  condition: z.enum(["EXCELLENT", "GOOD", "FAIR", "POOR"]).optional(),
  remarks: z.string().max(2000).nullable().optional(),
  clientUpdatedAt: z.iso.datetime().optional()
}).superRefine((body, context) => {
  const hasEnteredQuantity = body.enteredQuantity !== undefined;
  const hasEnteredUnit = body.enteredUnit !== undefined;
  if (hasEnteredQuantity !== hasEnteredUnit) {
    context.addIssue({ code: "custom", message: "enteredQuantity and enteredUnit must be provided together" });
  }
  if (body.quantityKg !== undefined && hasEnteredQuantity) {
    context.addIssue({ code: "custom", message: "Provide quantityKg or an entered quantity and unit, not both" });
  }
  if (Object.keys(body).length === 1) {
    context.addIssue({ code: "custom", message: "Provide at least one field to update" });
  }
});

async function getFarmerProfile(userId: string) {
  const profile = await prisma.farmerProfile.findUnique({ where: { userId } });
  if (!profile) throw new AppError(403, "FARMER_PROFILE_REQUIRED", "Farmer profile is required");
  return profile;
}

async function getQuantityKg(
  cropId: string,
  quantityKg: number | undefined,
  enteredQuantity: number | undefined,
  enteredUnit: string | undefined
) {
  if (enteredQuantity === undefined || enteredUnit === undefined) {
    if (quantityKg === undefined) throw new AppError(422, "QUANTITY_REQUIRED", "Harvest quantity is required");
    return quantityKg;
  }

  const conversion = await prisma.cropUnitConversion.findUnique({
    where: { cropId_unitName: { cropId, unitName: enteredUnit } }
  });
  if (!conversion) throw new AppError(422, "UNKNOWN_CROP_UNIT", "Unit is not configured for this crop");
  const converted = Number((enteredQuantity * Number(conversion.kgPerUnit)).toFixed(2));
  if (!Number.isFinite(converted) || converted <= 0 || converted > 99_999_999.99) {
    throw new AppError(422, "INVALID_QUANTITY", "Converted quantity is outside the supported range");
  }
  return converted;
}

async function validateCrop(cropId: string) {
  const crop = await prisma.crop.findUnique({ where: { id: cropId }, select: { isActive: true } });
  if (!crop || !crop.isActive) throw new AppError(422, "CROP_UNAVAILABLE", "Crop is not available");
}

async function validateFarmerMembership(userId: string, cooperativeId: string | null | undefined) {
  if (!cooperativeId) return;
  const membership = await prisma.cooperativeMembership.findFirst({
    where: {
      userId,
      cooperativeId,
      membershipRole: "MEMBER",
      status: "ACTIVE",
      cooperative: { verificationStatus: "VERIFIED" }
    },
    select: { id: true }
  });
  if (!membership) throw new AppError(403, "COOPERATIVE_MEMBERSHIP_REQUIRED", "An active membership in a verified cooperative is required");
}

harvestsRouter.get("/", requireRole("FARMER", "COOP_MANAGER", "ADMIN"), async (req, res, next) => {
  try {
    if (req.authUser!.role === "FARMER") {
      const profile = await getFarmerProfile(req.authUser!.id);
      return res.json({
        data: await prisma.harvestRecord.findMany({
          where: { farmerId: profile.id, deletedAt: null },
          include: { crop: { select: { id: true, nameEn: true, nameFil: true } } },
          orderBy: { harvestedAt: "desc" }
        })
      });
    }
    if (req.authUser!.role === "COOP_MANAGER") {
      const memberships = await prisma.cooperativeMembership.findMany({
        where: {
          userId: req.authUser!.id,
          membershipRole: "MANAGER",
          status: "ACTIVE",
          cooperative: { verificationStatus: "VERIFIED" }
        },
        select: { cooperativeId: true }
      });
      return res.json({
        data: await prisma.harvestRecord.findMany({
          where: {
            cooperativeId: { in: memberships.map(({ cooperativeId }) => cooperativeId) },
            deletedAt: null
          },
          include: { crop: { select: { id: true, nameEn: true, nameFil: true } } },
          orderBy: { harvestedAt: "desc" }
        })
      });
    }
    res.json({
      data: await prisma.harvestRecord.findMany({
        where: { deletedAt: null },
        include: { crop: { select: { id: true, nameEn: true, nameFil: true } } },
        orderBy: { harvestedAt: "desc" }
      })
    });
  } catch (error) {
    next(error);
  }
});

harvestsRouter.get("/:id", requireRole("FARMER", "COOP_MANAGER", "ADMIN"), async (req, res, next) => {
  try {
    const id = Array.isArray(req.params.id) ? req.params.id[0] : req.params.id;
    const record = await prisma.harvestRecord.findFirst({
      where: { id, deletedAt: null },
      include: { crop: { select: { id: true, nameEn: true, nameFil: true } } }
    });
    if (!record) throw new AppError(404, "NOT_FOUND", "Harvest record not found");
    if (req.authUser!.role === "FARMER") {
      const profile = await getFarmerProfile(req.authUser!.id);
      if (record.farmerId !== profile.id) throw new AppError(403, "FORBIDDEN", "Not your harvest record");
    } else if (req.authUser!.role === "COOP_MANAGER") {
      const membership = record.cooperativeId
        ? await prisma.cooperativeMembership.findFirst({
            where: {
              userId: req.authUser!.id,
              cooperativeId: record.cooperativeId,
              membershipRole: "MANAGER",
              status: "ACTIVE",
              cooperative: { verificationStatus: "VERIFIED" }
            },
            select: { id: true }
          })
        : null;
      if (!membership) throw new AppError(403, "FORBIDDEN", "Not your cooperative's harvest record");
    }
    res.json({ data: record });
  } catch (error) {
    next(error);
  }
});

harvestsRouter.post("/", requireRole("FARMER"), validate(createHarvestSchema), async (req, res, next) => {
  try {
    const user = req.authUser!;
    const input = req.body as z.infer<typeof createHarvestSchema>;
    const profile = await getFarmerProfile(user.id);
    await validateCrop(input.cropId);
    await validateFarmerMembership(user.id, input.cooperativeId);
    const now = new Date();
    const quantityKg = await getQuantityKg(
      input.cropId,
      input.quantityKg,
      input.enteredQuantity,
      input.enteredUnit
    );
    const record = await prisma.harvestRecord.create({
      data: {
        id: input.id ?? randomUUID(),
        farmerId: profile.id,
        cooperativeId: input.cooperativeId ?? null,
        cropId: input.cropId,
        quantityKg,
        enteredQuantity: input.enteredQuantity,
        enteredUnit: input.enteredUnit,
        harvestedAt: new Date(input.harvestedAt),
        availableFrom: input.availableFrom ? new Date(input.availableFrom) : null,
        condition: input.condition,
        remarks: input.remarks,
        clientCreatedAt: input.clientCreatedAt ? new Date(input.clientCreatedAt) : now,
        clientUpdatedAt: input.clientUpdatedAt ? new Date(input.clientUpdatedAt) : now,
        createdBy: user.id
      },
      include: { crop: { select: { id: true, nameEn: true, nameFil: true } } }
    });
    res.status(201).json({ data: record });
  } catch (error) {
    next(error);
  }
});

harvestsRouter.patch("/:id", requireRole("FARMER"), validate(updateHarvestSchema), async (req, res, next) => {
  try {
    const id = Array.isArray(req.params.id) ? req.params.id[0] : req.params.id;
    const user = req.authUser!;
    const input = req.body as z.infer<typeof updateHarvestSchema>;
    const profile = await getFarmerProfile(user.id);
    const existing = await prisma.harvestRecord.findFirst({
      where: { id, farmerId: profile.id, deletedAt: null }
    });
    if (!existing) throw new AppError(404, "NOT_FOUND", "Harvest record not found");
    if (existing.rowVersion !== input.rowVersion) {
      throw new AppError(409, "VERSION_CONFLICT", "Harvest record has changed; reload before updating");
    }

    const cropId = input.cropId ?? existing.cropId;
    if (input.cropId !== undefined) await validateCrop(cropId);
    const cooperativeId = input.cooperativeId === undefined ? existing.cooperativeId : input.cooperativeId;
    if (input.cooperativeId !== undefined) await validateFarmerMembership(user.id, cooperativeId);
    const data: Prisma.HarvestRecordUncheckedUpdateManyInput = {
      rowVersion: { increment: 1 },
      clientUpdatedAt: input.clientUpdatedAt ? new Date(input.clientUpdatedAt) : new Date()
    };
    if (input.cropId !== undefined) data.cropId = cropId;
    if (input.cooperativeId !== undefined) data.cooperativeId = cooperativeId;
    if (input.harvestedAt !== undefined) data.harvestedAt = new Date(input.harvestedAt);
    if (input.availableFrom !== undefined) {
      data.availableFrom = input.availableFrom === null ? null : new Date(input.availableFrom);
    }
    if (input.condition !== undefined) data.condition = input.condition;
    if (input.remarks !== undefined) data.remarks = input.remarks;

    const hasQuantityUpdate = input.quantityKg !== undefined ||
      input.enteredQuantity !== undefined ||
      input.cropId !== undefined;
    if (input.quantityKg !== undefined) {
      data.quantityKg = input.quantityKg;
      data.enteredQuantity = null;
      data.enteredUnit = null;
    } else if (input.enteredQuantity !== undefined && input.enteredUnit !== undefined) {
      data.quantityKg = await getQuantityKg(cropId, undefined, input.enteredQuantity, input.enteredUnit);
      data.enteredQuantity = input.enteredQuantity;
      data.enteredUnit = input.enteredUnit;
    } else if (hasQuantityUpdate && existing.enteredQuantity !== null && existing.enteredUnit !== null) {
      data.quantityKg = await getQuantityKg(
        cropId,
        undefined,
        Number(existing.enteredQuantity),
        existing.enteredUnit
      );
    }

    const updated = await prisma.harvestRecord.updateMany({
      where: { id, farmerId: profile.id, deletedAt: null, rowVersion: input.rowVersion },
      data
    });
    if (updated.count !== 1) {
      throw new AppError(409, "VERSION_CONFLICT", "Harvest record has changed; reload before updating");
    }
    const record = await prisma.harvestRecord.findUnique({
      where: { id },
      include: { crop: { select: { id: true, nameEn: true, nameFil: true } } }
    });
    if (!record || record.deletedAt !== null) {
      throw new AppError(409, "HARVEST_CHANGED", "Harvest record is no longer available");
    }
    res.json({ data: record });
  } catch (error) {
    next(error);
  }
});

harvestsRouter.delete("/:id", requireRole("FARMER"), async (req, res, next) => {
  try {
    const id = Array.isArray(req.params.id) ? req.params.id[0] : req.params.id;
    const profile = await getFarmerProfile(req.authUser!.id);
    const existing = await prisma.harvestRecord.findFirst({
      where: { id, farmerId: profile.id, deletedAt: null },
      select: { rowVersion: true }
    });
    if (!existing) throw new AppError(404, "NOT_FOUND", "Harvest record not found");
    const deleted = await prisma.harvestRecord.updateMany({
      where: { id, farmerId: profile.id, deletedAt: null, rowVersion: existing.rowVersion },
      data: { deletedAt: new Date(), rowVersion: { increment: 1 } }
    });
    if (deleted.count !== 1) {
      throw new AppError(409, "VERSION_CONFLICT", "Harvest record has changed; reload before deleting");
    }
    res.status(204).send();
  } catch (error) {
    next(error);
  }
});
