export type UserRole = 'FARMER' | 'COOP_MANAGER' | 'BUYER' | 'ADMIN'
export type VerificationStatus = 'PENDING' | 'VERIFIED' | 'REJECTED' | 'SUSPENDED'
export type CropCondition = 'EXCELLENT' | 'GOOD' | 'FAIR' | 'POOR'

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

export interface CropUnit {
  unitName: string
  kgPerUnit: string | number
}

export interface Crop {
  id: string
  nameEn: string
  nameFil: string | null
  category: string
  isActive: boolean
  units: CropUnit[]
}

export interface Cooperative {
  id: string
  name: string
  verificationStatus: VerificationStatus
  regionCode?: string | null
  provinceCode?: string | null
  cityMunCode?: string | null
  barangayCode?: string | null
}

export interface CooperativeMembership {
  id: string
  cooperativeId: string
  userId: string
  membershipRole: 'MEMBER' | 'MANAGER'
  status: 'PENDING' | 'ACTIVE' | 'REMOVED'
  cooperative: Cooperative
  user?: { id: string; fullName: string; email: string; role: UserRole }
}

export interface HarvestRecord {
  id: string
  cropId: string
  cooperativeId: string | null
  quantityKg: string | number
  enteredQuantity: string | number | null
  enteredUnit: string | null
  harvestedAt: string
  availableFrom: string | null
  condition: CropCondition
  remarks: string | null
  rowVersion: number
  crop?: Pick<Crop, 'id' | 'nameEn' | 'nameFil'>
}

export interface HarvestInput {
  cropId: string
  cooperativeId?: string
  quantityKg: number
  harvestedAt: string
  condition: CropCondition
  remarks?: string
}

export interface AdminUser extends AppProfile {
  farmerProfile?: { farmName: string | null } | null
  buyerProfile?: { businessName: string } | null
}

export class ApiError extends Error {
  readonly code: string
  readonly status: number

  constructor(message: string, code: string, status: number) {
    super(message)
    this.code = code
    this.status = status
  }
}

const apiBaseUrl = import.meta.env.VITE_API_BASE_URL

type HttpMethod = 'GET' | 'POST' | 'PATCH' | 'DELETE'

async function send(path: string, accessToken: string, method: HttpMethod, body?: unknown): Promise<Response> {
  if (!apiBaseUrl) {
    throw new Error('Set VITE_API_BASE_URL in web/.env.local.')
  }
  return fetch(`${apiBaseUrl}${path}`, {
    method,
    headers: {
      Authorization: `Bearer ${accessToken}`,
      ...(body === undefined ? {} : { 'Content-Type': 'application/json' }),
    },
    ...(body === undefined ? {} : { body: JSON.stringify(body) }),
  })
}

async function request<T>(path: string, accessToken: string, method: HttpMethod = 'GET', body?: unknown): Promise<T> {
  const response = await send(path, accessToken, method, body)
  let result: { data?: T; error?: { code?: string; message?: string } }
  try {
    result = await response.json() as { data?: T; error?: { code?: string; message?: string } }
  } catch (cause) {
    if (cause instanceof SyntaxError) {
      throw new Error('The API returned an invalid response.')
    }
    throw cause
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

async function requestNoContent(path: string, accessToken: string, method: HttpMethod, body?: unknown): Promise<void> {
  const response = await send(path, accessToken, method, body)
  if (response.status === 204) return
  let result: { error?: { code?: string; message?: string } } = {}
  try {
    result = await response.json() as { error?: { code?: string; message?: string } }
  } catch (cause) {
    if (!(cause instanceof SyntaxError)) throw cause
  }
  if (!response.ok) {
    throw new ApiError(
      result.error?.message ?? `API request failed (${response.status}).`,
      result.error?.code ?? 'API_ERROR',
      response.status,
    )
  }
  throw new Error('The API returned an unexpected response.')
}

export function getMyProfile(accessToken: string): Promise<AppProfile> {
  return request<AppProfile>('/auth/me', accessToken)
}

export function createMyProfile(accessToken: string, payload: RegistrationPayload): Promise<AppProfile> {
  return request<AppProfile>('/auth/register-profile', accessToken, 'POST', payload)
}

export function getCrops(accessToken: string): Promise<Crop[]> {
  return request<Crop[]>('/crops', accessToken)
}

export function getHarvests(accessToken: string): Promise<HarvestRecord[]> {
  return request<HarvestRecord[]>('/harvests', accessToken)
}

export function createHarvest(accessToken: string, input: HarvestInput): Promise<HarvestRecord> {
  return request<HarvestRecord>('/harvests', accessToken, 'POST', input)
}

export function updateHarvest(
  accessToken: string,
  id: string,
  input: Partial<HarvestInput> & { rowVersion: number },
): Promise<HarvestRecord> {
  return request<HarvestRecord>(`/harvests/${encodeURIComponent(id)}`, accessToken, 'PATCH', input)
}

export function deleteHarvest(accessToken: string, id: string): Promise<void> {
  return requestNoContent(`/harvests/${encodeURIComponent(id)}`, accessToken, 'DELETE')
}

export function getCooperatives(accessToken: string): Promise<Cooperative[]> {
  return request<Cooperative[]>('/cooperatives', accessToken)
}

export function createCooperative(accessToken: string, name: string): Promise<Cooperative> {
  return request<Cooperative>('/cooperatives', accessToken, 'POST', { name })
}

export function getMemberships(accessToken: string): Promise<CooperativeMembership[]> {
  return request<CooperativeMembership[]>('/memberships', accessToken)
}

export function requestMembership(accessToken: string, cooperativeId: string): Promise<CooperativeMembership> {
  return request<CooperativeMembership>('/memberships', accessToken, 'POST', { cooperativeId })
}

export function updateMembership(
  accessToken: string,
  id: string,
  action: 'APPROVE' | 'REMOVE',
): Promise<CooperativeMembership> {
  return request<CooperativeMembership>(
    `/memberships/${encodeURIComponent(id)}`,
    accessToken,
    'PATCH',
    { action },
  )
}

export function getAdminUsers(accessToken: string): Promise<AdminUser[]> {
  return request<AdminUser[]>('/admin/users', accessToken)
}

export function verifyUser(
  accessToken: string,
  id: string,
  verificationStatus: Exclude<VerificationStatus, 'PENDING'>,
): Promise<AdminUser> {
  return request<AdminUser>(
    `/admin/users/${encodeURIComponent(id)}/verification`,
    accessToken,
    'PATCH',
    { verificationStatus },
  )
}

export function verifyCooperative(
  accessToken: string,
  id: string,
  verificationStatus: Exclude<VerificationStatus, 'PENDING'>,
): Promise<Cooperative> {
  return request<Cooperative>(
    `/admin/cooperatives/${encodeURIComponent(id)}/verification`,
    accessToken,
    'PATCH',
    { verificationStatus },
  )
}
