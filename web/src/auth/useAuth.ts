import { useContext } from 'react'
import { authContext } from './AuthContext'

export function useAuth() {
  const context = useContext(authContext)
  if (!context) throw new Error('useAuth must be used inside AuthProvider.')
  return context
}
