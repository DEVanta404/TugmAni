import { afterAll, beforeAll, describe, expect, it, vi } from "vitest";
import express from "express";
import request from "supertest";

const realDb = process.env.TEST_DATABASE_URL;
const testUserId = "10000000-0000-4000-8000-000000000001";

const getUser = vi.hoisted(() => vi.fn());
vi.mock("../lib/supabase.js", () => ({
  supabaseAdmin: { auth: { getUser } }
}));

import { prisma } from "../lib/prisma.js";
import { errorHandler } from "../middleware/errorHandler.js";
import { harvestsRouter } from "./harvests.js";

const app = express();
app.use(express.json());
app.use("/api/v1/harvests", harvestsRouter);
app.use(errorHandler);

function testUuid(n: number) {
  return `20000000-0000-4000-8000-${n.toString().padStart(12, "0")}`;
}

const testDeviceId = "30000000-0000-4000-8000-000000000001";

describe.skipIf(!realDb)("real database harvest sync", () => {
  let cropId: string;

  beforeAll(async () => {
    getUser.mockResolvedValue({
      data: { user: { id: testUserId } },
      error: null
    });
    await prisma.harvestRecord.deleteMany({});
    await prisma.cropUnitConversion.deleteMany({});
    await prisma.crop.deleteMany({});
    await prisma.farmerProfile.deleteMany({});
    await prisma.user.deleteMany({ where: { id: testUserId } });
    await prisma.user.create({
      data: {
        id: testUserId,
        email: "phase2-sync@example.test",
        fullName: "Phase 2 Farmer",
        role: "FARMER",
        verificationStatus: "VERIFIED",
        isActive: true
      }
    });
    await prisma.farmerProfile.create({
      data: { userId: testUserId, farmName: "Sync Test Farm" }
    });
    const crop = await prisma.crop.create({
      data: {
        nameEn: "Sync Rice",
        nameFil: "Palay",
        category: "GRAIN",
        isActive: true,
        units: {
          create: { unitName: "kg", kgPerUnit: 1 }
        }
      }
    });
    cropId = crop.id;
  });

  afterAll(async () => {
    await prisma.harvestRecord.deleteMany({});
    await prisma.cropUnitConversion.deleteMany({});
    await prisma.crop.deleteMany({});
    await prisma.farmerProfile.deleteMany({});
    await prisma.user.deleteMany({ where: { id: testUserId } });
  });

  function change(id: string, baseVersion: number, quantityKg = 10) {
    return {
      id,
      op: "upsert",
      baseVersion,
      data: {
        cropId,
        enteredQuantity: quantityKg,
        enteredUnit: "kg",
        quantityKg,
        harvestedAt: "2026-12-17T00:00:00.000Z",
        condition: "GOOD",
        remarks: "real-database-sync",
        clientCreatedAt: "2026-12-17T00:00:00.000Z",
        clientUpdatedAt: `2026-12-17T00:${String(quantityKg).padStart(2, "0")}:00.000Z`
      }
    };
  }

  it("handles 10 parallel creates with exactly one row", async () => {
    const id = testUuid(1);
    const responses = await Promise.all(
      Array.from({ length: 10 }, () =>
        request(app)
          .post("/api/v1/harvests/sync")
          .set("Authorization", "Bearer real-test-token")
          .set("Content-Type", "application/json")
          .send(JSON.stringify({ deviceId: testDeviceId, changes: [change(id, 0)] }))
      )
    );

    expect(responses.every((response) => response.status === 200)).toBe(true);
    expect(await prisma.harvestRecord.count({ where: { id } })).toBe(1);
    const record = await prisma.harvestRecord.findUnique({ where: { id } });
    expect(record?.rowVersion).toBe(1);
  });

  it("increments an update once across three identical replay requests", async () => {
    const id = testUuid(2);
    const create = await request(app)
      .post("/api/v1/harvests/sync")
      .set("Authorization", "Bearer real-test-token")
      .send({ deviceId: testDeviceId, changes: [change(id, 0, 11)] });
    expect(create.body.data[0].status).toBe("applied");

    const update = change(id, 1, 12);
    const replays = await Promise.all(
      [0, 1, 2].map(() =>
        request(app)
          .post("/api/v1/harvests/sync")
          .set("Authorization", "Bearer real-test-token")
          .send({ deviceId: testDeviceId, changes: [update] })
      )
    );
    const record = await prisma.harvestRecord.findUnique({ where: { id } });
    console.info("Concurrent update replay diagnostics", JSON.stringify({
      responses: replays.map((response) => ({
        httpStatus: response.status,
        status: response.body.data?.[0]?.status,
        rowVersion: response.body.data?.[0]?.rowVersion
      })),
      finalDbRow: record
    }, null, 2));
    expect(replays.map((response) => response.body.data[0].status).sort())
      .toEqual(["applied", "duplicate", "duplicate"]);
    expect(replays.map((response) => response.body.data[0].rowVersion)).toEqual([2, 2, 2]);
    expect(record?.rowVersion).toBe(2);
  });

  it("replays delete twice as duplicate tombstone", async () => {
    const id = testUuid(3);
    await request(app)
      .post("/api/v1/harvests/sync")
      .set("Authorization", "Bearer real-test-token")
      .send({ deviceId: testDeviceId, changes: [change(id, 0, 13)] });
    const deleteChange = { id, op: "delete", baseVersion: 1 };
    const deletions = await Promise.all(
      [0, 1].map(() =>
        request(app)
          .post("/api/v1/harvests/sync")
          .set("Authorization", "Bearer real-test-token")
          .send({ deviceId: testDeviceId, changes: [deleteChange] })
      )
    );
    expect(deletions.filter((response) => response.body.data[0].status === "applied")).toHaveLength(1);
    expect(deletions.filter((response) => response.body.data[0].status === "duplicate")).toHaveLength(1);
    const record = await prisma.harvestRecord.findUnique({ where: { id } });
    expect(record?.deletedAt).not.toBeNull();
    expect(record?.rowVersion).toBe(2);
  });

  it("returns conflict plus serverRecord for stale different data", async () => {
    const id = testUuid(4);
    await request(app)
      .post("/api/v1/harvests/sync")
      .set("Authorization", "Bearer real-test-token")
      .send({ deviceId: testDeviceId, changes: [change(id, 0, 14)] });
    await request(app)
      .post("/api/v1/harvests/sync")
      .set("Authorization", "Bearer real-test-token")
      .send({ deviceId: testDeviceId, changes: [change(id, 1, 15)] });
    const staleChange = change(id, 1, 16);
    staleChange.data.clientUpdatedAt = change(id, 1, 15).data.clientUpdatedAt;
    const stale = await request(app)
      .post("/api/v1/harvests/sync")
      .set("Authorization", "Bearer real-test-token")
      .send({ deviceId: testDeviceId, changes: [staleChange] });
    expect(stale.body.data[0].status).toBe("conflict");
    expect(stale.body.data[0].serverRecord.id).toBe(id);
  });

  it("isolates a rejected item from a valid item in the same batch", async () => {
    const validId = testUuid(5);
    const invalidId = testUuid(6);
    const invalid = change(invalidId, 0, 17);
    invalid.data.cropId = "00000000-0000-4000-8000-000000000099";
    const response = await request(app)
      .post("/api/v1/harvests/sync")
      .set("Authorization", "Bearer real-test-token")
      .send({
        deviceId: testDeviceId,
        changes: [change(validId, 0, 17), invalid]
      });
    expect(response.body.data[0].status).toBe("applied");
    expect(response.body.data[1].status).toBe("rejected");
  });
});
