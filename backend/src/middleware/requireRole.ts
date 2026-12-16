import { NextFunction, Request, Response } from "express";
import { UserRole } from "../generated/prisma/client.js";
import { AppError } from "./errorHandler.js";

export function requireRole(...roles: UserRole[]) {
  return (req: Request, _res: Response, next: NextFunction) => {
    if (!req.authUser) return next(new AppError(401, "UNAUTHENTICATED", "Authentication required"));
    if (!roles.includes(req.authUser.role)) return next(new AppError(403, "FORBIDDEN", "Wrong role"));
    if ((req.authUser.role === "COOP_MANAGER" || req.authUser.role === "BUYER") &&
        req.authUser.verificationStatus !== "VERIFIED") {
      return next(new AppError(403, "PENDING_VERIFICATION", "Verification is required"));
    }
    next();
  };
}
