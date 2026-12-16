import { beforeEach, describe, expect, it, vi } from "vitest";
import express from "express";
import request from "supertest";

const mocks = vi.hoisted(() => ({
  prisma: {
    user: { findUnique: vi.fn() },
    farmerProfile: { findUnique: vi.fn() },
    cooperativeMembership: { findMany: vi.fn(), findFirst: vi.fn() },
    harvestRecord: { findMany: vi.fn(), findFirst: vi.fn() }
  },
  getUser: vi.fn()
}));

vi.mock("../lib/prisma.js", () => ({ prisma: mocks.prisma }));
vi.mock("../lib/supabase.js", () => ({
  supabaseAdmin: { auth: { getUser: mocks.getUser } }
}));

import { errorHandler } from "../middleware/errorHandler.js";
import { harvestsRouter } from "./harvests.js";

const app = express();
app.use(express.json());
app.use("/api/v1/harvests", harvestsRouter);
app.use(errorHandler);

const manager = {
  id: "00000000-0000-4000-8000-000000000001",
  role: "COOP_MANAGER",
  verificationStatus: "VERIFIED",
  isActive: true
};

describe("harvest ownership", () => {
  beforeEach(() => {
    vi.resetAllMocks();
    mocks.getUser.mockResolvedValue({ data: { user: { id: manager.id } }, error: null });
    mocks.prisma.user.findUnique.mockResolvedValue(manager);
    mocks.prisma.cooperativeMembership.findMany.mockResolvedValue([
      { cooperativeId: "00000000-0000-4000-8000-000000000010" }
    ]);
    mocks.prisma.cooperativeMembership.findFirst.mockResolvedValue(null);
  });

  it("prevents a manager from reading a harvest outside their cooperative", async () => {
    mocks.prisma.harvestRecord.findFirst.mockResolvedValue({
      id: "00000000-0000-4000-8000-000000000020",
      farmerId: "00000000-0000-4000-8000-000000000030",
      cooperativeId: "00000000-0000-4000-8000-000000000011",
      deletedAt: null
    });

    const response = await request(app)
      .get("/api/v1/harvests/00000000-0000-4000-8000-000000000020")
      .set("Authorization", "Bearer valid-session-token");

    expect(response.status).toBe(403);
    expect(response.body.error.code).toBe("FORBIDDEN");
  });

  it("returns only harvests belonging to the manager's active cooperatives", async () => {
    mocks.prisma.harvestRecord.findMany.mockResolvedValue([]);

    const response = await request(app)
      .get("/api/v1/harvests")
      .set("Authorization", "Bearer valid-session-token");

    expect(response.status).toBe(200);
    expect(mocks.prisma.harvestRecord.findMany).toHaveBeenCalledWith(expect.objectContaining({
      where: {
        cooperativeId: { in: ["00000000-0000-4000-8000-000000000010"] },
        deletedAt: null
      }
    }));
  });

  it("does not query harvests when the farmer profile is missing", async () => {
    mocks.prisma.user.findUnique.mockResolvedValue({
      ...manager,
      role: "FARMER"
    });
    mocks.prisma.farmerProfile.findUnique.mockResolvedValue(null);

    const response = await request(app)
      .get("/api/v1/harvests")
      .set("Authorization", "Bearer valid-session-token");

    expect(response.status).toBe(403);
    expect(mocks.prisma.harvestRecord.findMany).not.toHaveBeenCalled();
  });
});
