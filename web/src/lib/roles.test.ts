import { describe, expect, it } from 'vitest'
import { dashboardPath } from './roles'
import type { AppProfile } from './api'

const profile = (role: AppProfile['role'], verificationStatus: AppProfile['verificationStatus']): AppProfile => ({
  id: 'user-id',
  email: 'user@example.com',
  fullName: 'Test User',
  role,
  verificationStatus,
  isActive: true,
})

describe('dashboardPath', () => {
  it('sends pending managers and buyers to verification status', () => {
    expect(dashboardPath(profile('COOP_MANAGER', 'PENDING'))).toBe('/pending')
    expect(dashboardPath(profile('BUYER', 'PENDING'))).toBe('/pending')
  })

  it('routes verified users to their role dashboard', () => {
    expect(dashboardPath(profile('FARMER', 'VERIFIED'))).toBe('/farmer')
    expect(dashboardPath(profile('COOP_MANAGER', 'VERIFIED'))).toBe('/manager')
    expect(dashboardPath(profile('BUYER', 'VERIFIED'))).toBe('/buyer')
    expect(dashboardPath(profile('ADMIN', 'VERIFIED'))).toBe('/admin')
  })
})
