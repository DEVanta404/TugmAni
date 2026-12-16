export interface PushProvider {
  send(userId: string, title: string, body: string, payload?: Record<string, unknown>): Promise<void>;
}

export class NoopPushProvider implements PushProvider {
  async send(_userId: string, _title: string, _body: string, _payload?: Record<string, unknown>): Promise<void> {}
}

import { prisma } from "../../lib/prisma.js";
import { NotificationType, Prisma } from "../../generated/prisma/client.js";

export class NotificationService {
  constructor(private pushProvider: PushProvider = new NoopPushProvider()) {}
  async create(userId: string, type: NotificationType, title: string, body: string, payload?: Prisma.JsonObject) {
    const notification = await prisma.notification.create({ data: { userId, type, title, body, payload } });
    await this.pushProvider.send(userId, title, body, payload);
    return notification;
  }
}
