# Notification types and recipients

- `SYSTEM_ANNOUNCEMENT`: selected users or all active users
- `ACCOUNT_VERIFIED`: the affected account
- `MEMBERSHIP_UPDATE`: the affected member and relevant cooperative manager
- Placeholder types are reserved for later phases.

No push is sent in Phase 1. `NoopPushProvider` satisfies the delivery interface.
