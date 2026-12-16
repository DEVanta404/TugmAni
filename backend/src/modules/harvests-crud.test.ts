import { beforeEach, describe, expect, it, vi } from "vitest";
import express from "express";
import request from "supertest";

const mocks = vi.hoisted(() => ({
  prisma: {
    user: { findUnique: vi.fn() },
    farmerProfile: { findUnique: vi.fn() },
    crop: { findUnique: vi.fn() },
    cropUnitConversion: { findUnique: vi.fn() },
    cooperativeMembership: { findMany: vi.fn(), findFirst: vi.fn() },
    harvestRecord: { findMany: vi.fn(), findFirst: vi.fn(), create: vi.fn() }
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
const farmerProfileId = "00000000-0000-4000-8000-000000000002";
const cropId = "00000000-0000-4000-8000-000000000003";

const app = express();
app.use(express.json());
app.use("/api/v1/harvests", harvestsRouter);
app.use(errorHandler);

describe("harvest creation", () => {
  beforeEach(() => {
    vi.resetAllMocks();
    mocks.getUser.mockResolvedValue({ data: { user: { id: userId } }, error: null });
    mocks.prisma.user.findUnique.mockResolvedValue({
      id: userId,
      role: "FARMER",
      verificationStatus: "VERIFIED",
      isActive: true
    });
    mocks.prisma.farmerProfile.findUnique.mockResolvedValue({ id: farmerProfileId, userId });
    mocks.prisma.crop.findUnique.mockResolvedValue({ isActive: true });
    mocks.prisma.harvestRecord.create.mockImplementation(({ data }) => Promise.resolve(data));
  });

  it("derives harvest ownership from the authenticated user", async () => {
    const response = await request(app)
      .post("/api/v1/harvests")
      .set("Authorization", "Bearer valid-session-token")
      .send({
        farmerId: "00000000-0000-4000-8000-000000000099",
        cropId,
        quantityKg: 12.5,
        harvestedAt: "2026-12-17T00:00:00.000Z",
        condition: "GOOD"
      });

    expect(response.status).toBe(201);
    expect(mocks.prisma.harvestRecord.create).toHaveBeenCalledWith(expect.objectContaining({
      data: expect.objectContaining({ farmerId: farmerProfileId, cropId, quantityKg: 12.5 })
    }));
    expect(mocks.prisma.harvestRecord.create.mock.calls[0][0].data.farmerId)
      .not.toBe("00000000-0000-4000-8000-000000000099");
  });

  it("converts configured local units to kilograms", async () => {
    mocks.prisma.cropUnitConversion.findUnique.mockResolvedValue({ kgPerUnit: 25 });

    const response = await request(app)
      .post("/api/v1/harvests")
      .set("Authorization", "Bearer valid-session-token")
      .send({
        cropId,
        enteredQuantity: 2,
        enteredUnit: "sack",
        harvestedAt: "2026-12-17T00:00:00.000Z",
        condition: "GOOD"
      });

    expect(response.status).toBe(201);
    expect(mocks.prisma.harvestRecord.create.mock.calls[0][0].data.quantityKg).toBe(50);
  });
});
