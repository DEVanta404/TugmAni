import { randomUUID } from "node:crypto";
import { createHash } from "node:crypto";
import { Prisma } from "../generated/prisma/client.js";
import { Router } from "express";
import { z } from "zod";
import { prisma } from "../lib/prisma.js";
import { authenticate } from "../middleware/auth.js";
import { AppError } from "../middleware/errorHandler.js";
import { requireRole } from "../middleware/requireRole.js";
import { validate } from "../middleware/validate.js";
import { env } from "../config/env.js";

export const harvestsRouter = Router();
harvestsRouter.use(authenticate);

const syncBatchSchema = z.object({
  deviceId: z.uuid(),
  changes: z.array(z.object({
    id: z.uuid(),
    op: z.enum(["upsert", "delete"]),
    baseVersion: z.number().int().nonnegative(),
    data: z.object({
      cropId: z.uuid().optional(),
      enteredQuantity: z.number().positive().max(env.MAX_HARVEST_QUANTITY_KG).optional(),
      enteredUnit: z.string().trim().min(1).max(64).optional(),
      quantityKg: z.number().positive().max(env.MAX_HARVEST_QUANTITY_KG).optional(),
      harvestedAt: z.iso.datetime().optional(),
      availableFrom: z.iso.datetime().nullable().optional(),
      condition: z.enum(["EXCELLENT", "GOOD", "FAIR", "POOR"]).optional(),
      remarks: z.string().max(2000).nullable().optional(),
      clientCreatedAt: z.iso.datetime().optional(),
      clientUpdatedAt: z.iso.datetime().optional()
    }).optional()
  }).passthrough()).max(50)
});

const metricsHarnessIdsSchema = z.object({
  ids: z.array(z.uuid()).length(2).refine((ids) => new Set(ids).size === 2)
});
const metricsHarnessCountSchema = z.object({
  ids: z.array(z.uuid()).length(100).refine((ids) => new Set(ids).size === 100)
});

const createHarvestSchema = z.object({
  id: z.uuid().optional(),
  cropId: z.uuid(),
  cooperativeId: z.uuid().nullable().optional(),
  quantityKg: z.number().positive().max(env.MAX_HARVEST_QUANTITY_KG).optional(),
  enteredQuantity: z.number().positive().max(env.MAX_HARVEST_QUANTITY_KG).optional(),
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
  quantityKg: z.number().positive().max(env.MAX_HARVEST_QUANTITY_KG).optional(),
  enteredQuantity: z.number().positive().max(env.MAX_HARVEST_QUANTITY_KG).optional(),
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
  if (!Number.isFinite(converted) || converted <= 0 || converted > env.MAX_HARVEST_QUANTITY_KG) {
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

function serializeServerRecord(record: any) {
  if (!record) return null;
  return {
    ...record,
    quantityKg: record.quantityKg == null ? null : Number(record.quantityKg),
    enteredQuantity: record.enteredQuantity == null ? null : Number(record.enteredQuantity)
  };
}

function changeHash(change: z.infer<typeof syncBatchSchema>["changes"][number]) {
  return createHash("sha256").update(JSON.stringify({
    id: change.id,
    op: change.op,
    baseVersion: change.baseVersion,
    data: change.data ?? null
  })).digest("hex");
}

function encodeCursor(updatedAt: Date, id: string) {
  return Buffer.from(`${updatedAt.toISOString()}|${id}`).toString("base64url");
}

function decodeCursor(cursor: string): { updatedAt: Date; id: string } | null {
  try {
    const decoded = Buffer.from(cursor, "base64url").toString("utf8");
    const separator = decoded.lastIndexOf("|");
    if (separator < 1) return null;
    const updatedAt = new Date(decoded.slice(0, separator));
    const id = decoded.slice(separator + 1);
    if (Number.isNaN(updatedAt.getTime()) || !id) return null;
    return { updatedAt, id };
  } catch {
    return null;
  }
}

if (env.NODE_ENV === "development" && env.SYNC_METRICS_HARNESS_ENABLED) {
  harvestsRouter.get(
    "/metrics-harness/status",
    requireRole("FARMER"),
    (_req, res) => res.json({ data: { enabled: true } })
  );

  harvestsRouter.post(
    "/metrics-harness/force-conflict",
    requireRole("FARMER"),
    validate(metricsHarnessIdsSchema),
    async (req, res, next) => {
      try {
        const profile = await getFarmerProfile(req.authUser!.id);
        const { ids } = req.body as z.infer<typeof metricsHarnessIdsSchema>;
        const bumped = await prisma.$transaction(async (tx) => {
          const records = await tx.harvestRecord.findMany({
            where: {
              id: { in: ids },
              farmerId: profile.id,
              deletedAt: null
            },
            select: { id: true }
          });
          if (records.length !== ids.length) {
            throw new AppError(
              404,
              "METRICS_RECORDS_NOT_FOUND",
              "The requested active test records were not found"
            );
          }
          const result = await tx.harvestRecord.updateMany({
            where: {
              id: { in: ids },
              farmerId: profile.id,
              deletedAt: null
            },
            data: { rowVersion: { increment: 1 } }
          });
          if (result.count !== ids.length) {
            throw new AppError(
              409,
              "METRICS_CONFLICT_BUMP_FAILED",
              "Could not bump both test records"
            );
          }
          return result.count;
        });
        res.json({ data: { bumped } });
      } catch (error) {
        next(error);
      }
    }
  );

  harvestsRouter.post(
    "/metrics-harness/counts",
    requireRole("FARMER"),
    validate(metricsHarnessCountSchema),
    async (req, res, next) => {
      try {
        const profile = await getFarmerProfile(req.authUser!.id);
        const { ids } = req.body as z.infer<typeof metricsHarnessCountSchema>;
        const [counts] = await prisma.$queryRaw<Array<{
          record_count: string;
          duplicate_count: string;
          tombstone_count: string;
          min_row_version: number | null;
          max_row_version: number | null;
        }>>`
          SELECT
            COUNT(*)::text AS record_count,
            (COUNT(*) - COUNT(DISTINCT id))::text AS duplicate_count,
            COUNT(*) FILTER (WHERE deleted_at IS NOT NULL)::text AS tombstone_count,
            MIN(row_version)::int AS min_row_version,
            MAX(row_version)::int AS max_row_version
          FROM harvest_records
          WHERE farmer_id = ${profile.id}::uuid
            AND id IN (${Prisma.join(ids.map((id) => Prisma.sql`${id}::uuid`))})
        `;
        res.json({
          data: {
            records: Number(counts.record_count),
            duplicateIds: Number(counts.duplicate_count),
            tombstones: Number(counts.tombstone_count),
            minRowVersion: counts.min_row_version,
            maxRowVersion: counts.max_row_version
          }
        });
      } catch (error) {
        next(error);
      }
    }
  );
}

harvestsRouter.post("/sync", requireRole("FARMER"), validate(syncBatchSchema), async (req, res, next) => {
  try {
    const profile = await getFarmerProfile(req.authUser!.id);
    const input = req.body as z.infer<typeof syncBatchSchema>;
    const results = [];

    for (const change of input.changes) {
      try {
        const result = await prisma.$transaction(async (tx: any) => {
          const existing = await tx.harvestRecord.findUnique({
            where: { id: change.id },
            include: { crop: { select: { id: true, nameEn: true, nameFil: true } } }
          });
          const requestHash = changeHash(change);

          if (change.op === "delete") {
            if (!existing) {
              return { id: change.id, status: "rejected", rowVersion: 0, serverRecord: null,
                error: { code: "NOT_FOUND", message: "Harvest record was not found" } };
            }
            if (existing.farmerId !== profile.id) {
              return { id: change.id, status: "rejected", rowVersion: existing.rowVersion, serverRecord: null,
                error: { code: "FORBIDDEN", message: "Not your harvest record" } };
            }
            if (existing.deletedAt) {
              if (existing.lastChangeHash === requestHash) {
                return { id: change.id, status: "duplicate", rowVersion: existing.rowVersion,
                  serverRecord: serializeServerRecord(existing) };
              }
              return { id: change.id, status: "conflict", rowVersion: existing.rowVersion,
                serverRecord: serializeServerRecord(existing) };
            }
            if (existing.lastChangeHash === requestHash) {
              return { id: change.id, status: "duplicate", rowVersion: existing.rowVersion,
                serverRecord: serializeServerRecord(existing) };
            }
            if (change.baseVersion !== existing.rowVersion) {
              return { id: change.id, status: "conflict", rowVersion: existing.rowVersion,
                serverRecord: serializeServerRecord(existing) };
            }
            const deletedAt = new Date();
            const deletion = await tx.harvestRecord.updateMany({
              where: {
                id: change.id,
                farmerId: profile.id,
                rowVersion: change.baseVersion,
                deletedAt: null
              },
              data: {
                deletedAt,
                updatedAt: deletedAt,
                rowVersion: { increment: 1 },
                lastChangeHash: requestHash
              }
            });
            if (deletion.count === 1) {
              const deleted = await tx.harvestRecord.findUnique({
                where: { id: change.id },
                include: { crop: { select: { id: true, nameEn: true, nameFil: true } } }
              });
              if (!deleted) {
                return { id: change.id, status: "rejected", rowVersion: 0, serverRecord: null,
                  error: { code: "NOT_FOUND", message: "Harvest record was not found" } };
              }
              return { id: change.id, status: "applied", rowVersion: deleted.rowVersion,
                serverRecord: serializeServerRecord(deleted) };
            }
            const latest = await tx.harvestRecord.findUnique({
              where: { id: change.id },
              include: { crop: { select: { id: true, nameEn: true, nameFil: true } } }
            });
            if (!latest) {
              return { id: change.id, status: "rejected", rowVersion: 0, serverRecord: null,
                error: { code: "NOT_FOUND", message: "Harvest record was not found" } };
            }
            if (latest.farmerId !== profile.id) {
              return { id: change.id, status: "rejected", rowVersion: latest.rowVersion, serverRecord: null,
                error: { code: "FORBIDDEN", message: "Not your harvest record" } };
            }
            if (latest.lastChangeHash === requestHash) {
              return { id: change.id, status: "duplicate", rowVersion: latest.rowVersion,
                serverRecord: serializeServerRecord(latest) };
            }
            return { id: change.id, status: "conflict", rowVersion: latest.rowVersion,
              serverRecord: serializeServerRecord(latest) };
          }

          const data = change.data;
          if (!data?.cropId || data.enteredQuantity === undefined || data.enteredUnit === undefined ||
              data.quantityKg === undefined || !data.harvestedAt || !data.condition ||
              !data.clientCreatedAt || !data.clientUpdatedAt) {
            if (existing && existing.farmerId !== profile.id) {
              return { id: change.id, status: "rejected", rowVersion: existing.rowVersion, serverRecord: null,
                error: { code: "FORBIDDEN", message: "Not your harvest record" } };
            }
            return { id: change.id, status: "rejected", rowVersion: existing?.rowVersion ?? 0,
              serverRecord: existing ? serializeServerRecord(existing) : null,
              error: { code: "VALIDATION_ERROR", message: "Missing required harvest fields" } };
          }

          if (existing) {
            if (existing.farmerId !== profile.id) {
              return { id: change.id, status: "rejected", rowVersion: existing.rowVersion, serverRecord: null,
                error: { code: "FORBIDDEN", message: "Not your harvest record" } };
            }
            if (change.baseVersion === 0) {
              return { id: change.id, status: "duplicate", rowVersion: existing.rowVersion,
                serverRecord: serializeServerRecord(existing) };
            }
            if (existing.lastChangeHash === requestHash) {
              return { id: change.id, status: "duplicate", rowVersion: existing.rowVersion,
                serverRecord: serializeServerRecord(existing) };
            }
            if (change.baseVersion < existing.rowVersion) {
              return { id: change.id, status: "conflict", rowVersion: existing.rowVersion,
                serverRecord: serializeServerRecord(existing) };
            }
            if (change.baseVersion !== existing.rowVersion) {
              return { id: change.id, status: "conflict", rowVersion: existing.rowVersion,
                serverRecord: serializeServerRecord(existing) };
            }
          }

          const crop = await tx.crop.findUnique({ where: { id: data.cropId }, select: { isActive: true } });
          if (!crop || !crop.isActive) {
            throw new AppError(422, "CROP_UNAVAILABLE", "Crop is not available");
          }
          if (new Date(data.harvestedAt).getTime() > Date.now() + 5 * 60 * 1000) {
            throw new AppError(422, "FUTURE_HARVEST", "Harvest date cannot be in the future");
          }
          let kgPerUnit = 1;
          if (data.enteredUnit !== "kg") {
            const conversion = await tx.cropUnitConversion.findUnique({
              where: { cropId_unitName: { cropId: data.cropId, unitName: data.enteredUnit } }
            });
            if (!conversion) throw new AppError(422, "UNKNOWN_CROP_UNIT", "Unit is not configured for this crop");
            kgPerUnit = Number(conversion.kgPerUnit);
          }
          const quantityKg = Number((data.enteredQuantity * kgPerUnit).toFixed(2));
          if (quantityKg <= 0 || quantityKg > env.MAX_HARVEST_QUANTITY_KG) {
            throw new AppError(422, "INVALID_QUANTITY", "Converted quantity is outside the supported range");
          }
          if (Math.abs(quantityKg - data.quantityKg) > 0.02) {
            throw new AppError(422, "QUANTITY_MISMATCH", "quantityKg does not match the crop unit conversion");
          }
          if (quantityKg < 0.01) throw new AppError(422, "INVALID_QUANTITY", "Quantity must be greater than zero");

          const membership = await tx.cooperativeMembership.findFirst({
            where: {
              userId: req.authUser!.id,
              membershipRole: "MEMBER",
              status: "ACTIVE"
            },
            select: { cooperativeId: true },
            orderBy: { updatedAt: "desc" }
          });
          const cooperativeId = membership?.cooperativeId ?? null;
          const now = new Date();
          const recordData = {
            farmerId: profile.id,
            cooperativeId,
            cropId: data.cropId,
            quantityKg,
            enteredQuantity: data.enteredQuantity,
            enteredUnit: data.enteredUnit,
            harvestedAt: new Date(data.harvestedAt),
            availableFrom: data.availableFrom ? new Date(data.availableFrom) : null,
            condition: data.condition,
            remarks: data.remarks ?? null,
            clientCreatedAt: new Date(data.clientCreatedAt),
            clientUpdatedAt: new Date(data.clientUpdatedAt),
            serverReceivedAt: now,
            updatedAt: now,
            lastChangeHash: requestHash,
            deletedAt: null,
            createdBy: req.authUser!.id
          };

          if (!existing) {
            if (change.baseVersion !== 0) {
              throw new AppError(409, "VERSION_CONFLICT", "A new record must use baseVersion 0");
            }
            const created = await tx.harvestRecord.create({
              data: { id: change.id, ...recordData, rowVersion: 1 },
              include: { crop: { select: { id: true, nameEn: true, nameFil: true } } }
            });
            return { id: change.id, status: "applied", rowVersion: created.rowVersion,
              serverRecord: serializeServerRecord(created) };
          }

          const update = await tx.harvestRecord.updateMany({
            where: {
              id: change.id,
              farmerId: profile.id,
              rowVersion: change.baseVersion,
              deletedAt: null
            },
            data: { ...recordData, rowVersion: { increment: 1 } }
          });
          if (update.count === 1) {
            const updated = await tx.harvestRecord.findUnique({
              where: { id: change.id },
              include: { crop: { select: { id: true, nameEn: true, nameFil: true } } }
            });
            if (!updated) {
              return { id: change.id, status: "rejected", rowVersion: 0, serverRecord: null,
                error: { code: "NOT_FOUND", message: "Harvest record was not found" } };
            }
            return { id: change.id, status: "applied", rowVersion: updated.rowVersion,
              serverRecord: serializeServerRecord(updated) };
          }

          const latest = await tx.harvestRecord.findUnique({
            where: { id: change.id },
            include: { crop: { select: { id: true, nameEn: true, nameFil: true } } }
          });
          if (!latest) {
            return { id: change.id, status: "rejected", rowVersion: 0, serverRecord: null,
              error: { code: "NOT_FOUND", message: "Harvest record was not found" } };
          }
          if (latest.farmerId !== profile.id) {
            return { id: change.id, status: "rejected", rowVersion: latest.rowVersion, serverRecord: null,
              error: { code: "FORBIDDEN", message: "Not your harvest record" } };
          }
          if (latest.lastChangeHash === requestHash) {
            return { id: change.id, status: "duplicate", rowVersion: latest.rowVersion,
              serverRecord: serializeServerRecord(latest) };
          }
          return { id: change.id, status: "conflict", rowVersion: latest.rowVersion,
            serverRecord: serializeServerRecord(latest) };
        });
        results.push(result);
      } catch (error: any) {
        if (error && (error.code === "P2002" || error.meta?.target?.includes("id"))) {
          const existing = await prisma.harvestRecord.findUnique({
            where: { id: change.id },
            include: { crop: { select: { id: true, nameEn: true, nameFil: true } } }
          });
          if (existing && existing.farmerId === profile.id) {
            results.push({
              id: change.id,
              status: "duplicate",
              rowVersion: existing.rowVersion,
              serverRecord: serializeServerRecord(existing)
            });
            continue;
          }
          results.push({
            id: change.id,
            status: "rejected",
            rowVersion: existing?.rowVersion ?? 0,
            serverRecord: null,
            error: {
              code: existing ? "FORBIDDEN" : "REJECTED",
              message: existing ? "Not your harvest record" : "Change could not be applied"
            }
          });
          continue;
        }
        const code = error instanceof AppError ? error.code : "REJECTED";
        const message = error instanceof AppError ? error.message : "Change could not be applied";
        results.push({
          id: change.id,
          status: "rejected",
          rowVersion: 0,
          serverRecord: null,
          error: { code, message }
        });
      }
    }

    res.json({ data: results });
  } catch (error) {
    next(error);
  }
});

harvestsRouter.get("/changes", requireRole("FARMER"), async (req, res, next) => {
  try {
    const profile = await getFarmerProfile(req.authUser!.id);
    const limit = Math.min(Math.max(Number(req.query.limit) || 100, 1), 500);
    const cursor = typeof req.query.cursor === "string" ? decodeCursor(req.query.cursor) : null;
    if (typeof req.query.cursor === "string" && !cursor) {
      throw new AppError(422, "INVALID_CURSOR", "Invalid sync cursor");
    }

    const records = await prisma.harvestRecord.findMany({
      where: {
        farmerId: profile.id,
        ...(cursor ? {
          OR: [
            { updatedAt: { gt: cursor.updatedAt } },
            { updatedAt: cursor.updatedAt, id: { gt: cursor.id } }
          ]
        } : {})
      },
      include: { crop: { select: { id: true, nameEn: true, nameFil: true } } },
      orderBy: [{ updatedAt: "asc" }, { id: "asc" }],
      take: limit + 1
    });
    const hasMore = records.length > limit;
    const page = hasMore ? records.slice(0, limit) : records;
    const last = page[page.length - 1];
    res.json({
      data: page.map(serializeServerRecord),
      nextCursor: last ? encodeCursor(last.updatedAt, last.id) : cursor ? req.query.cursor as string : null,
      hasMore
    });
  } catch (error) {
    next(error);
  }
});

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
