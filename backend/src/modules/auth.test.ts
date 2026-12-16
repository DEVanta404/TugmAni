import { beforeEach, describe, expect, it, vi } from "vitest";
import express from "express";
import request from "supertest";

const mocks = vi.hoisted(() => ({
  prisma: {
    user: { findUnique: vi.fn() },
    $transaction: vi.fn()
  },
  getUser: vi.fn()
}));

vi.mock("../lib/prisma.js", () => ({ prisma: mocks.prisma }));
vi.mock("../lib/supabase.js", () => ({
  supabaseAdmin: { auth: { getUser: mocks.getUser } }
}));

import { errorHandler } from "../middleware/errorHandler.js";
import { authRouter } from "./auth.js";

const app = express();
app.use(express.json());
app.use("/api/v1/auth", authRouter);
app.use(errorHandler);

describe("POST /api/v1/auth/register-profile", () => {
  beforeEach(() => {
    vi.resetAllMocks();
    mocks.getUser.mockResolvedValue({
      data: { user: { id: "00000000-0000-4000-8000-000000000001", email: "farmer@example.com" } },
      error: null
    });
    mocks.prisma.user.findUnique.mockResolvedValue(null);
    mocks.prisma.$transaction.mockResolvedValue({
      id: "00000000-0000-4000-8000-000000000001",
      email: "farmer@example.com",
      role: "FARMER"
    });
  });

  it("creates the first application profile using the authenticated Supabase identity", async () => {
    const response = await request(app)
      .post("/api/v1/auth/register-profile")
      .set("Authorization", "Bearer valid-session-token")
      .send({ fullName: "Farmer One", role: "FARMER", consent: true });

    expect(response.status).toBe(201);
    expect(mocks.getUser).toHaveBeenCalledWith("valid-session-token");
    expect(mocks.prisma.user.findUnique).toHaveBeenCalledWith({
      where: { id: "00000000-0000-4000-8000-000000000001" }
    });
    expect(mocks.prisma.$transaction).toHaveBeenCalledOnce();
  });
});
