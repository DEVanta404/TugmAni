import { beforeEach, describe, expect, it, vi } from "vitest";
import express from "express";
import request from "supertest";

const mocks = vi.hoisted(() => ({
  prisma: {
    user: { findUnique: vi.fn() },
    cooperative: { findFirst: vi.fn() },
    cooperativeMembership: {
      findUnique: vi.fn(),
      findFirst: vi.fn(),
      create: vi.fn(),
      update: vi.fn()
    }
  },
  getUser: vi.fn()
}));

vi.mock("../lib/prisma.js", () => ({ prisma: mocks.prisma }));
vi.mock("../lib/supabase.js", () => ({
  supabaseAdmin: { auth: { getUser: mocks.getUser } }
}));

import { errorHandler } from "../middleware/errorHandler.js";
import { membershipsRouter } from "./memberships.js";

const farmerId = "00000000-0000-4000-8000-000000000001";
const managerId = "00000000-0000-4000-8000-000000000002";
const cooperativeId = "00000000-0000-4000-8000-000000000003";
const membershipId = "00000000-0000-4000-8000-000000000004";

const app = express();
app.use(express.json());
app.use("/api/v1/memberships", membershipsRouter);
app.use(errorHandler);

describe("cooperative membership workflows", () => {
  beforeEach(() => {
    vi.resetAllMocks();
    mocks.getUser.mockResolvedValue({ data: { user: { id: farmerId } }, error: null });
    mocks.prisma.user.findUnique.mockResolvedValue({
      id: farmerId,
      role: "FARMER",
      verificationStatus: "VERIFIED",
      isActive: true
    });
  });

  it("lets farmers request membership in a verified cooperative", async () => {
    mocks.prisma.cooperative.findFirst.mockResolvedValue({ id: cooperativeId });
    mocks.prisma.cooperativeMembership.findUnique.mockResolvedValue(null);
    mocks.prisma.cooperativeMembership.create.mockResolvedValue({
      id: membershipId,
      cooperativeId,
      userId: farmerId,
      status: "PENDING"
    });

    const response = await request(app)
      .post("/api/v1/memberships")
      .set("Authorization", "Bearer valid-session-token")
      .send({ cooperativeId });

    expect(response.status).toBe(201);
    expect(mocks.prisma.cooperativeMembership.create).toHaveBeenCalledWith(expect.objectContaining({
      data: { cooperativeId, userId: farmerId, membershipRole: "MEMBER", status: "PENDING" }
    }));
  });

  it("does not let a manager approve memberships outside their cooperative", async () => {
    mocks.getUser.mockResolvedValue({ data: { user: { id: managerId } }, error: null });
    mocks.prisma.user.findUnique.mockResolvedValue({
      id: managerId,
      role: "COOP_MANAGER",
      verificationStatus: "VERIFIED",
      isActive: true
    });
    mocks.prisma.cooperativeMembership.findUnique.mockResolvedValue({
      id: membershipId,
      cooperativeId,
      membershipRole: "MEMBER",
      status: "PENDING",
      cooperative: { verificationStatus: "VERIFIED" },
      user: { role: "FARMER" }
    });
    mocks.prisma.cooperativeMembership.findFirst.mockResolvedValue(null);

    const response = await request(app)
      .patch(`/api/v1/memberships/${membershipId}`)
      .set("Authorization", "Bearer valid-session-token")
      .send({ action: "APPROVE" });

    expect(response.status).toBe(403);
    expect(response.body.error.code).toBe("FORBIDDEN");
    expect(mocks.prisma.cooperativeMembership.update).not.toHaveBeenCalled();
  });
});
