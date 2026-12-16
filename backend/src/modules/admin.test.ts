import { beforeEach, describe, expect, it, vi } from "vitest";
import express from "express";
import request from "supertest";

const mocks = vi.hoisted(() => ({
  prisma: {
    user: { findUnique: vi.fn(), findMany: vi.fn(), update: vi.fn() },
    cooperative: { findUnique: vi.fn(), update: vi.fn() }
  },
  getUser: vi.fn()
}));

vi.mock("../lib/prisma.js", () => ({ prisma: mocks.prisma }));
vi.mock("../lib/supabase.js", () => ({
  supabaseAdmin: { auth: { getUser: mocks.getUser } }
}));

import { errorHandler } from "../middleware/errorHandler.js";
import { adminRouter } from "./admin.js";

const admin = {
  id: "00000000-0000-4000-8000-000000000001",
  role: "ADMIN",
  verificationStatus: "VERIFIED",
  isActive: true
};
const manager = {
  id: "00000000-0000-4000-8000-000000000002",
  role: "COOP_MANAGER",
  verificationStatus: "PENDING"
};
const app = express();
app.use(express.json());
app.use("/api/v1/admin", adminRouter);
app.use(errorHandler);

describe("admin verification", () => {
  beforeEach(() => {
    vi.resetAllMocks();
    mocks.getUser.mockResolvedValue({ data: { user: { id: admin.id } }, error: null });
    mocks.prisma.user.findUnique.mockResolvedValue(admin);
  });

  it("lists registered users for the admin review queue", async () => {
    mocks.prisma.user.findMany.mockResolvedValue([manager]);

    const response = await request(app)
      .get("/api/v1/admin/users")
      .set("Authorization", "Bearer valid-session-token");

    expect(response.status).toBe(200);
    expect(response.body.data).toEqual([manager]);
    expect(mocks.prisma.user.findMany).toHaveBeenCalledWith(expect.objectContaining({ take: 200 }));
  });

  it("lets an admin verify a pending manager", async () => {
    mocks.prisma.user.findUnique
      .mockResolvedValueOnce(admin)
      .mockResolvedValueOnce(manager);
    mocks.prisma.user.update.mockResolvedValue({ ...manager, verificationStatus: "VERIFIED" });

    const response = await request(app)
      .patch(`/api/v1/admin/users/${manager.id}/verification`)
      .set("Authorization", "Bearer valid-session-token")
      .send({ verificationStatus: "VERIFIED" });

    expect(response.status).toBe(200);
    expect(mocks.prisma.user.update).toHaveBeenCalledWith({
      where: { id: manager.id },
      data: { verificationStatus: "VERIFIED" }
    });
  });
});
