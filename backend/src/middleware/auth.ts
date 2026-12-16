import { NextFunction, Request, Response } from "express";
import type { User as SupabaseUser } from "@supabase/supabase-js";
import { prisma } from "../lib/prisma.js";
import { supabaseAdmin } from "../lib/supabase.js";
import { AppError } from "./errorHandler.js";

declare global {
  namespace Express {
    interface Request {
      authUser?: Awaited<ReturnType<typeof prisma.user.findUnique>>;
      supabaseUser?: SupabaseUser;
    }
  }
}

async function getSupabaseUser(req: Request) {
  const token = req.headers.authorization?.match(/^Bearer (.+)$/i)?.[1];
  if (!token) throw new AppError(401, "UNAUTHENTICATED", "Authentication required");
  const { data, error } = await supabaseAdmin.auth.getUser(token);
  if (error || !data.user) throw new AppError(401, "UNAUTHENTICATED", "Invalid or expired session");
  return data.user;
}

export async function authenticateToken(req: Request, _res: Response, next: NextFunction) {
  try {
    req.supabaseUser = await getSupabaseUser(req);
    next();
  } catch (error) {
    next(error);
  }
}

export async function authenticate(req: Request, _res: Response, next: NextFunction) {
  try {
    const supabaseUser = await getSupabaseUser(req);
    req.supabaseUser = supabaseUser;
    const user = await prisma.user.findUnique({
      where: { id: supabaseUser.id },
      include: { farmerProfile: true, buyerProfile: true }
    });
    if (!user) throw new AppError(403, "PROFILE_NOT_FOUND", "Application profile does not exist");
    if (!user.isActive) throw new AppError(403, "ACCOUNT_INACTIVE", "Account is inactive");
    if (user.verificationStatus === "SUSPENDED") throw new AppError(403, "ACCOUNT_SUSPENDED", "Account is suspended");
    req.authUser = user;
    next();
  } catch (error) {
    next(error);
  }
}
