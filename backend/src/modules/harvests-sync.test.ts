import { beforeEach, describe, expect, it, vi } from "vitest";
import express from "express";
import request from "supertest";

const mocks = vi.hoisted(() => ({
  prisma: {
    user: { findUnique: vi.fn() },
    farmerProfile: { findUnique: vi.fn() },
    cooperativeMembership: { findFirst: vi.fn(), findMany: vi.fn() },
    harvestRecord: { findMany: vi.fn(), findUnique: vi.fn(), create: vi.fn(), update: vi.fn() },
    crop: { findUnique: vi.fn() },
    cropUnitConversion: { findUnique: vi.fn() },
    $transaction: vi.fn()
  },
  getUser: vi.fn()
}));

vi.mock("../lib/prisma.js", () => ({ prisma: mocks.prisma }));
vi.mock("../lib/supabase.js", () => ({
  supabaseAdmin: { auth: { getUser: mocks.getUser } }
}));

import { errorHandler } from "../middleware/errorHandler.js";
import { harvestsRouter } from "./harvests.js";

const userId = "00000000-0000-4000-8000-000000000001";
const farmerId = "00000000-0000-4000-8000-000000000002";
const cropId = "00000000-0000-4000-8000-000000000003";
const harvestId = "00000000-0000-4000-8000-000000000004";

const app = express();
app.use(express.json());
app.use("/api/v1/harvests", harvestsRouter);
app.use(errorHandler);

describe("harvest sync protocol", () => {
  beforeEach(() => {
    vi.resetAllMocks();
    mocks.getUser.mockResolvedValue({ data: { user: { id: userId } }, error: null });
    mocks.prisma.user.findUnique.mockResolvedValue({
      id: userId,
      role: "FARMER",
      verificationStatus: "VERIFIED",
      isActive: true
    });
    mocks.prisma.farmerProfile.findUnique.mockResolvedValue({ id: farmerId, userId });
  });

  it("replays an existing create as duplicate without incrementing", async () => {
    const existing = {
      id: harvestId,
      farmerId,
      rowVersion: 1,
      deletedAt: null,
      clientUpdatedAt: new Date("2026-12-17T00:00:00.000Z")
    };
    mocks.prisma.$transaction.mockImplementation(async (callback: (tx: any) => unknown) =>
      callback({
        ...mocks.prisma,
        harvestRecord: { findUnique: vi.fn().mockResolvedValue(existing) }
      })
    );

    const response = await request(app)
      .post("/api/v1/harvests/sync")
      .set("Authorization", "Bearer valid-session-token")
      .send({
        deviceId: "00000000-0000-4000-8000-000000000005",
        changes: [{
          id: harvestId,
          op: "upsert",
          baseVersion: 0,
          data: {
            cropId,
            enteredQuantity: 3,
            enteredUnit: "kg",
            quantityKg: 3,
            harvestedAt: "2026-12-17T00:00:00.000Z",
            condition: "GOOD",
            clientCreatedAt: "2026-12-17T00:00:00.000Z",
            clientUpdatedAt: "2026-12-17T00:00:00.000Z"
          }
        }]
      });

    expect(response.status).toBe(200);
    expect(response.body.data[0].status).toBe("duplicate");
    expect(response.body.data[0].rowVersion).toBe(1);
  });

  it("rejects a duplicate id owned by another farmer without server data leakage", async () => {
    mocks.prisma.$transaction.mockImplementation(async (callback: (tx: any) => unknown) =>
      callback({
        ...mocks.prisma,
        harvestRecord: {
          findUnique: vi.fn().mockResolvedValue({
            id: harvestId,
            farmerId: "00000000-0000-4000-8000-000000000099",
            rowVersion: 4,
            deletedAt: null
          })
        }
      })
    );

    const response = await request(app)
      .post("/api/v1/harvests/sync")
      .set("Authorization", "Bearer valid-session-token")
      .send({
        deviceId: "00000000-0000-4000-8000-000000000005",
        changes: [{ id: harvestId, op: "upsert", baseVersion: 0 }]
      });

    expect(response.status).toBe(200);
    expect(response.body.data[0].status).toBe("rejected");
    expect(response.body.data[0].serverRecord).toBeNull();
  });

  it("returns conflict for a stale update", async () => {
    const existing = {
      id: harvestId,
      farmerId,
      rowVersion: 3,
      deletedAt: null,
      clientUpdatedAt: new Date("2026-12-16T00:00:00.000Z")
    };
    mocks.prisma.$transaction.mockImplementation(async (callback: (tx: any) => unknown) =>
      callback({
        ...mocks.prisma,
        harvestRecord: { findUnique: vi.fn().mockResolvedValue(existing) }
      })
    );

    const response = await request(app)
      .post("/api/v1/harvests/sync")
      .set("Authorization", "Bearer valid-session-token")
      .send({
        deviceId: "00000000-0000-4000-8000-000000000005",
        changes: [{
          id: harvestId,
          op: "upsert",
          baseVersion: 2,
          data: {
            cropId,
            enteredQuantity: 3,
            enteredUnit: "kg",
            quantityKg: 3,
            harvestedAt: "2026-12-17T00:00:00.000Z",
            condition: "GOOD",
            clientCreatedAt: "2026-12-17T00:00:00.000Z",
            clientUpdatedAt: "2026-12-17T00:00:00.000Z"
          }
        }]
      });

    expect(response.status).toBe(200);
    expect(response.body.data[0].status).toBe("conflict");
    expect(response.body.data[0].rowVersion).toBe(3);
  });
});
