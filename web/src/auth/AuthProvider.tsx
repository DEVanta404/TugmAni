import { useCallback, useEffect, useMemo, useRef, useState } from 'react'
import type { ReactNode } from 'react'
import type { Session } from '@supabase/supabase-js'
import { ApiError, createMyProfile, getMyProfile } from '../lib/api'
import type { AppProfile, RegistrationPayload } from '../lib/api'
import { supabase } from '../lib/supabase'
import { authContext } from './AuthContext'

const registrationDraftKey = 'tugmani.registration-draft'

function readRegistrationDraft(): RegistrationPayload | null {
  const raw = window.sessionStorage.getItem(registrationDraftKey)
  if (!raw) return null
  try {
    return JSON.parse(raw) as RegistrationPayload
  } catch {
    clearRegistrationDraft()
    return null
  }
}

function clearRegistrationDraft() {
  window.sessionStorage.removeItem(registrationDraftKey)
}

function saveRegistrationDraft(payload: RegistrationPayload) {
  window.sessionStorage.setItem(registrationDraftKey, JSON.stringify(payload))
}

export function AuthProvider({ children }: { children: ReactNode }) {
  const [session, setSession] = useState<Session | null>(null)
  const [profile, setProfile] = useState<AppProfile | null>(null)
  const [loading, setLoading] = useState(true)
  const [needsProfile, setNeedsProfile] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const profileLoads = useRef(new Map<string, Promise<void>>())

  const loadProfile = useCallback((nextSession: Session | null): Promise<void> => {
    setSession(nextSession)
    setProfile(null)
    setNeedsProfile(false)
    setError(null)
    if (!nextSession) {
      setLoading(false)
      return Promise.resolve()
    }

    const activeLoad = profileLoads.current.get(nextSession.access_token)
    if (activeLoad) return activeLoad

    setLoading(true)
    const load = (async () => {
      try {
        const currentProfile = await getMyProfile(nextSession.access_token)
        setProfile(currentProfile)
      } catch (cause) {
        if (cause instanceof ApiError && cause.code === 'PROFILE_NOT_FOUND') {
          const draft = readRegistrationDraft()
          if (draft) {
            try {
              setProfile(await createMyProfile(nextSession.access_token, draft))
              clearRegistrationDraft()
            } catch (registrationError) {
              setNeedsProfile(true)
              setError(registrationError instanceof Error ? registrationError.message : 'Could not complete registration.')
            }
          } else {
            setNeedsProfile(true)
          }
        } else {
          setError(cause instanceof Error ? cause.message : 'Could not load your profile.')
        }
      } finally {
        setLoading(false)
      }
    })()
    profileLoads.current.set(nextSession.access_token, load)
    void load.then(
      () => profileLoads.current.delete(nextSession.access_token),
      () => profileLoads.current.delete(nextSession.access_token),
    )
    return load
  }, [])

  useEffect(() => {
    let active = true
    void supabase.auth.getSession().then(({ data, error: sessionError }) => {
      if (!active) return
      if (sessionError) {
        setError(sessionError.message)
        setLoading(false)
        return
      }
      void loadProfile(data.session)
    })
    const { data: { subscription } } = supabase.auth.onAuthStateChange((event, nextSession) => {
      if (event === 'INITIAL_SESSION') return
      void loadProfile(nextSession)
    })
    return () => {
      active = false
      subscription.unsubscribe()
    }
  }, [loadProfile])

  const signIn = useCallback(async (email: string, password: string) => {
    const { data, error: signInError } = await supabase.auth.signInWithPassword({ email, password })
    if (signInError) throw signInError
    await loadProfile(data.session)
  }, [loadProfile])

  const completeRegistration = useCallback(async (payload: RegistrationPayload) => {
    if (!session) throw new Error('Sign in before completing registration.')
    setError(null)
    setProfile(await createMyProfile(session.access_token, payload))
    setNeedsProfile(false)
    clearRegistrationDraft()
  }, [session])

  const signUp = useCallback(async (email: string, password: string, payload: RegistrationPayload) => {
    saveRegistrationDraft(payload)
    const { data, error: signUpError } = await supabase.auth.signUp({ email, password })
    if (signUpError) {
      clearRegistrationDraft()
      throw signUpError
    }
    if (!data.session) return false
    await loadProfile(data.session)
    return true
  }, [loadProfile])

  const signOut = useCallback(async () => {
    const { error: signOutError } = await supabase.auth.signOut()
    if (signOutError) throw signOutError
    setSession(null)
    setProfile(null)
    setNeedsProfile(false)
  }, [])

  const sendPasswordReset = useCallback(async (email: string) => {
    const { error: resetError } = await supabase.auth.resetPasswordForEmail(email, {
      redirectTo: `${window.location.origin}/reset-password`,
    })
    if (resetError) throw resetError
  }, [])

  const updatePassword = useCallback(async (password: string) => {
    const { error: updateError } = await supabase.auth.updateUser({ password })
    if (updateError) throw updateError
  }, [])

  const value = useMemo(() => ({
    session,
    profile,
    loading,
    needsProfile,
    error,
    signIn,
    signUp,
    completeRegistration,
    signOut,
    sendPasswordReset,
    updatePassword,
    refreshProfile: () => loadProfile(session),
  }), [
    session, profile, loading, needsProfile, error, signIn, signUp,
    completeRegistration, signOut, sendPasswordReset, updatePassword, loadProfile,
  ])

  return <authContext.Provider value={value}>{children}</authContext.Provider>
}
