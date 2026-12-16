export type UserRole = 'FARMER' | 'COOP_MANAGER' | 'BUYER' | 'ADMIN'
export type VerificationStatus = 'PENDING' | 'VERIFIED' | 'REJECTED' | 'SUSPENDED'

export interface AppProfile {
  id: string
  email: string
  fullName: string
  role: UserRole
  verificationStatus: VerificationStatus
  isActive: boolean
}

export interface RegistrationPayload {
  fullName: string
  phone?: string
  role: Exclude<UserRole, 'ADMIN'>
  consent: true
  profile?: {
    farmName?: string
    businessName?: string
    buyerType?: 'RESTAURANT' | 'WHOLESALER' | 'RETAILER' | 'PUBLIC_MARKET' | 'LGU_PROGRAM' | 'OTHER'
  }
}

export class ApiError extends Error {
  readonly code: string
  readonly status: number

  constructor(
    message: string,
    code: string,
    status: number,
  ) {
    super(message)
    this.code = code
    this.status = status
  }
}

const apiBaseUrl = import.meta.env.VITE_API_BASE_URL

async function request<T>(path: string, accessToken: string, body?: unknown): Promise<T> {
  if (!apiBaseUrl) {
    throw new Error('Set VITE_API_BASE_URL in web/.env.local.')
  }

  const response = await fetch(`${apiBaseUrl}${path}`, {
    method: body === undefined ? 'GET' : 'POST',
    headers: {
      Authorization: `Bearer ${accessToken}`,
      ...(body === undefined ? {} : { 'Content-Type': 'application/json' }),
    },
    ...(body === undefined ? {} : { body: JSON.stringify(body) }),
  })

  const result = await response.json() as {
    data?: T
    error?: { code?: string; message?: string }
  }
  if (!response.ok) {
    throw new ApiError(
      result.error?.message ?? `API request failed (${response.status}).`,
      result.error?.code ?? 'API_ERROR',
      response.status,
    )
  }
  if (result.data === undefined) {
    throw new Error('The API response did not contain data.')
  }
  return result.data
}

export function getMyProfile(accessToken: string): Promise<AppProfile> {
  return request<AppProfile>('/auth/me', accessToken)
}

export function createMyProfile(accessToken: string, payload: RegistrationPayload): Promise<AppProfile> {
  return request<AppProfile>('/auth/register-profile', accessToken, payload)
}
