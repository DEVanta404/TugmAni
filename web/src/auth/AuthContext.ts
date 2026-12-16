import { createContext } from 'react'
import type { Session } from '@supabase/supabase-js'
import type { AppProfile, RegistrationPayload } from '../lib/api'

export interface AuthContextValue {
  session: Session | null
  profile: AppProfile | null
  loading: boolean
  needsProfile: boolean
  error: string | null
  signIn(email: string, password: string): Promise<void>
  signUp(email: string, password: string, payload: RegistrationPayload): Promise<boolean>
  completeRegistration(payload: RegistrationPayload): Promise<void>
  signOut(): Promise<void>
  sendPasswordReset(email: string): Promise<void>
  updatePassword(password: string): Promise<void>
  refreshProfile(): Promise<void>
}

export const authContext = createContext<AuthContextValue | null>(null)
