import { describe, expect, it } from "vitest";
import request from "supertest";
import { app } from "./app.js";

describe("TugmAni API foundation", () => {
  it("reports health", async () => {
    const response = await request(app).get("/health");
    expect(response.status).toBe(200);
    expect(response.body.status).toBe("ok");
  });
  it("rejects protected routes without a bearer token", async () => {
    const response = await request(app).get("/api/v1/users/me");
    expect(response.status).toBe(401);
    expect(response.body.error.code).toBe("UNAUTHENTICATED");
  });
});
