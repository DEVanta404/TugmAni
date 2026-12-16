import type { AppProfile } from './api'

export function dashboardPath(profile: AppProfile): string {
  if (
    (profile.role === 'COOP_MANAGER' || profile.role === 'BUYER') &&
    profile.verificationStatus !== 'VERIFIED'
  ) {
    return '/pending'
  }

  switch (profile.role) {
    case 'FARMER':
      return '/farmer'
    case 'COOP_MANAGER':
      return '/manager'
    case 'BUYER':
      return '/buyer'
    case 'ADMIN':
      return '/admin'
  }
}
