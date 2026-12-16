import { lazy, Suspense, useState } from 'react'
import type { FormEvent, ReactNode } from 'react'
import { BrowserRouter, Link, Navigate, Route, Routes, useNavigate } from 'react-router-dom'
import { AuthProvider } from './auth/AuthProvider'
import { useAuth } from './auth/useAuth'
import type { RegistrationPayload, UserRole } from './lib/api'
import { dashboardPath } from './lib/roles'

const RoleWorkbench = lazy(() =>
  import('./RoleWorkbench').then(({ RoleWorkbench }) => ({ default: RoleWorkbench })),
)

const roles: UserRole[] = ['FARMER', 'COOP_MANAGER', 'BUYER', 'ADMIN']

function LoadingPage() {
  return <main className="auth"><p>Checking your session…</p></main>
}

function HomeRedirect() {
  const auth = useAuth()
  if (auth.loading) return <LoadingPage />
  if (!auth.session) return <Navigate to="/login" replace />
  if (auth.error) {
    return <main className="auth"><h1>Could not load your profile</h1><p role="alert">{auth.error}</p><button onClick={() => void auth.refreshProfile()}>Try again</button></main>
  }
  if (auth.needsProfile) return <Navigate to="/register" replace />
  if (auth.profile) return <Navigate to={dashboardPath(auth.profile)} replace />
  return <Navigate to="/login" replace />
}

function ProtectedRoute({ allowed, children }: { allowed: UserRole[]; children: ReactNode }) {
  const auth = useAuth()
  if (auth.loading) return <LoadingPage />
  if (!auth.session) return <Navigate to="/login" replace />
  if (auth.error) {
    return (
      <main className="auth">
        <h1>Could not load your profile</h1>
        <p role="alert">{auth.error}</p>
        <button onClick={() => void auth.refreshProfile()}>Try again</button>
      </main>
    )
  }
  if (auth.needsProfile) return <Navigate to="/register" replace />
  if (!auth.profile) return <LoadingPage />
  if (!allowed.includes(auth.profile.role)) return <Navigate to={dashboardPath(auth.profile)} replace />
  if (
    (auth.profile.role === 'COOP_MANAGER' || auth.profile.role === 'BUYER') &&
    auth.profile.verificationStatus !== 'VERIFIED'
  ) {
    return <Navigate to="/pending" replace />
  }
  return children
}

function Shell({ title, links }: { title: string; links: { label: string; path: string }[] }) {
  const { profile, session, signOut } = useAuth()
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()

  async function handleSignOut() {
    try {
      await signOut()
      navigate('/login', { replace: true })
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : 'Could not sign out.')
    }
  }

  return (
    <div className="app-shell">
      <aside>
        <strong>TugmAni</strong>
        <nav>{links.map((link) => <Link key={link.path} to={link.path}>{link.label}</Link>)}</nav>
        <button onClick={() => void handleSignOut()}>Log out</button>
      </aside>
      <main>
        <h1>{title}</h1>
        {error && <p role="alert">{error}</p>}
        {profile && session && (
          <Suspense fallback={<p>Loading workspace…</p>}>
            <RoleWorkbench profile={profile} accessToken={session.access_token} />
          </Suspense>
        )}
      </main>
    </div>
  )
}

function LoginPage() {
  const { signIn } = useAuth()
  const navigate = useNavigate()
  const [email, setEmail] = useState('')
  const [password, setPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [busy, setBusy] = useState(false)

  async function submit(event: FormEvent<HTMLFormElement>) {
    event.preventDefault()
    setError(null)
    setBusy(true)
    try {
      await signIn(email, password)
      navigate('/', { replace: true })
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : 'Could not sign in.')
    } finally {
      setBusy(false)
    }
  }

  return (
    <main className="auth">
      <h1>Log in to TugmAni</h1>
      <form onSubmit={submit}>
        <label>Email<input type="email" autoComplete="email" required value={email} onChange={(event) => setEmail(event.target.value)} /></label>
        <label>Password<input type="password" autoComplete="current-password" required value={password} onChange={(event) => setPassword(event.target.value)} /></label>
        {error && <p role="alert">{error}</p>}
        <button type="submit" disabled={busy}>{busy ? 'Signing in…' : 'Log in'}</button>
      </form>
      <Link to="/forgot-password">Forgot password?</Link>
      <Link to="/register">Create an account</Link>
    </main>
  )
}

function RegisterPage() {
  const { session, profile, loading, needsProfile, signUp, completeRegistration, error: authError } = useAuth()
  const navigate = useNavigate()
  const [email, setEmail] = useState('')
  const [password, setPassword] = useState('')
  const [fullName, setFullName] = useState('')
  const [phone, setPhone] = useState('')
  const [role, setRole] = useState<Exclude<UserRole, 'ADMIN'>>('FARMER')
  const [farmName, setFarmName] = useState('')
  const [businessName, setBusinessName] = useState('')
  const [buyerType, setBuyerType] = useState<NonNullable<RegistrationPayload['profile']>['buyerType']>('OTHER')
  const [message, setMessage] = useState<string | null>(null)
  const [error, setError] = useState<string | null>(null)
  const [busy, setBusy] = useState(false)

  if (loading) return <LoadingPage />
  if (profile) return <Navigate to={dashboardPath(profile)} replace />
  if (session && !needsProfile && authError) {
    return <main className="auth"><h1>Registration unavailable</h1><p role="alert">{authError}</p></main>
  }

  async function submit(event: FormEvent<HTMLFormElement>) {
    event.preventDefault()
    setError(null)
    setMessage(null)
    setBusy(true)
    const payload: RegistrationPayload = {
      fullName,
      phone: phone || undefined,
      role,
      consent: true,
      profile: role === 'FARMER'
        ? { farmName: farmName || undefined }
        : role === 'BUYER'
          ? { businessName, buyerType }
          : undefined,
    }
    try {
      if (session) {
        await completeRegistration(payload)
        navigate(role === 'FARMER' ? '/farmer' : '/pending', { replace: true })
      } else {
        const hasSession = await signUp(email, password, payload)
        if (hasSession) {
          navigate(role === 'FARMER' ? '/farmer' : '/pending', { replace: true })
        } else {
          setMessage('Check your email to confirm your account, then log in to finish setting up your profile.')
        }
      }
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : 'Could not complete registration.')
    } finally {
      setBusy(false)
    }
  }

  return (
    <main className="auth">
      <h1>{session ? 'Complete your profile' : 'Create a TugmAni account'}</h1>
      <form onSubmit={submit}>
        {!session && <>
          <label>Email<input type="email" autoComplete="email" required value={email} onChange={(event) => setEmail(event.target.value)} /></label>
          <label>Password<input type="password" autoComplete="new-password" minLength={8} required value={password} onChange={(event) => setPassword(event.target.value)} /></label>
        </>}
        <label>Full name<input autoComplete="name" required minLength={2} value={fullName} onChange={(event) => setFullName(event.target.value)} /></label>
        <label>Phone<input type="tel" autoComplete="tel" value={phone} onChange={(event) => setPhone(event.target.value)} /></label>
        <label>Account type
          <select value={role} onChange={(event) => setRole(event.target.value as Exclude<UserRole, 'ADMIN'>)}>
            <option value="FARMER">Farmer</option>
            <option value="COOP_MANAGER">Cooperative manager</option>
            <option value="BUYER">Buyer</option>
          </select>
        </label>
        {role === 'FARMER' && <label>Farm name (optional)<input value={farmName} onChange={(event) => setFarmName(event.target.value)} /></label>}
        {role === 'BUYER' && <>
          <label>Business name<input required value={businessName} onChange={(event) => setBusinessName(event.target.value)} /></label>
          <label>Business type
            <select value={buyerType} onChange={(event) => setBuyerType(event.target.value as typeof buyerType)}>
              <option value="RESTAURANT">Restaurant</option>
              <option value="WHOLESALER">Wholesaler</option>
              <option value="RETAILER">Retailer</option>
              <option value="PUBLIC_MARKET">Public market</option>
              <option value="LGU_PROGRAM">LGU program</option>
              <option value="OTHER">Other</option>
            </select>
          </label>
        </>}
        <label className="consent"><input type="checkbox" required /> I consent to the processing of my personal data under the Data Privacy Act (RA 10173).</label>
        {(error || authError) && <p role="alert">{error ?? authError}</p>}
        {message && <p role="status">{message}</p>}
        <button type="submit" disabled={busy}>{busy ? 'Submitting…' : session ? 'Complete registration' : 'Create account'}</button>
      </form>
      {!session && <Link to="/login">Already have an account? Log in</Link>}
    </main>
  )
}

function ForgotPasswordPage() {
  const { sendPasswordReset } = useAuth()
  const [email, setEmail] = useState('')
  const [message, setMessage] = useState<string | null>(null)
  const [error, setError] = useState<string | null>(null)

  async function submit(event: FormEvent<HTMLFormElement>) {
    event.preventDefault()
    setError(null)
    setMessage(null)
    try {
      await sendPasswordReset(email)
      setMessage('If the account exists, a password reset link has been sent.')
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : 'Could not send the reset link.')
    }
  }

  return (
    <main className="auth">
      <h1>Reset password</h1>
      <form onSubmit={submit}>
        <label>Email<input type="email" required value={email} onChange={(event) => setEmail(event.target.value)} /></label>
        {error && <p role="alert">{error}</p>}
        {message && <p role="status">{message}</p>}
        <button type="submit">Send reset link</button>
      </form>
      <Link to="/login">Back to log in</Link>
    </main>
  )
}

function ResetPasswordPage() {
  const { updatePassword } = useAuth()
  const [password, setPassword] = useState('')
  const [message, setMessage] = useState<string | null>(null)
  const [error, setError] = useState<string | null>(null)

  async function submit(event: FormEvent<HTMLFormElement>) {
    event.preventDefault()
    setError(null)
    setMessage(null)
    try {
      await updatePassword(password)
      setMessage('Password updated. You can now return to the app.')
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : 'Could not update your password.')
    }
  }

  return (
    <main className="auth">
      <h1>Choose a new password</h1>
      <form onSubmit={submit}>
        <label>New password<input type="password" minLength={8} required value={password} onChange={(event) => setPassword(event.target.value)} /></label>
        {error && <p role="alert">{error}</p>}
        {message && <p role="status">{message}</p>}
        <button type="submit">Update password</button>
      </form>
      <Link to="/login">Log in</Link>
    </main>
  )
}

function PendingPage() {
  const auth = useAuth()
  if (auth.loading) return <LoadingPage />
  if (!auth.session) return <Navigate to="/login" replace />
  if (auth.needsProfile) return <Navigate to="/register" replace />
  if (!auth.profile) return <main className="auth"><p role="alert">{auth.error ?? 'Profile unavailable.'}</p></main>
  if (auth.profile.verificationStatus === 'VERIFIED') return <Navigate to={dashboardPath(auth.profile)} replace />
  return (
    <main className="auth">
      <h1>Pending verification</h1>
      <p>Your account is awaiting administrator verification. Role-specific features remain unavailable until then.</p>
      <button onClick={() => void auth.signOut()}>Log out</button>
    </main>
  )
}

function AppRoutes() {
  return (
    <Routes>
      <Route path="/" element={<HomeRedirect />} />
      <Route path="/login" element={<LoginPage />} />
      <Route path="/register" element={<RegisterPage />} />
      <Route path="/forgot-password" element={<ForgotPasswordPage />} />
      <Route path="/reset-password" element={<ResetPasswordPage />} />
      <Route path="/pending" element={<PendingPage />} />
      <Route path="/profile" element={<ProtectedRoute allowed={roles}><Shell title="Profile" links={[{ label: 'Dashboard', path: '/' }]} /></ProtectedRoute>} />
      <Route path="/farmer" element={<ProtectedRoute allowed={['FARMER']}><Shell title="Farmer Dashboard" links={[{ label: 'Harvests', path: '/farmer/harvests' }, { label: 'Memberships', path: '/farmer/memberships' }, { label: 'Profile', path: '/profile' }]} /></ProtectedRoute>} />
      <Route path="/farmer/harvests" element={<ProtectedRoute allowed={['FARMER']}><Shell title="Harvests" links={[{ label: 'Dashboard', path: '/farmer' }, { label: 'Profile', path: '/profile' }]} /></ProtectedRoute>} />
      <Route path="/farmer/memberships" element={<ProtectedRoute allowed={['FARMER']}><Shell title="Memberships" links={[{ label: 'Dashboard', path: '/farmer' }, { label: 'Profile', path: '/profile' }]} /></ProtectedRoute>} />
      <Route path="/manager" element={<ProtectedRoute allowed={['COOP_MANAGER']}><Shell title="Cooperative Manager Dashboard" links={[{ label: 'Members', path: '/manager/members' }, { label: 'Harvests', path: '/manager/harvests' }, { label: 'Profile', path: '/profile' }]} /></ProtectedRoute>} />
      <Route path="/manager/members" element={<ProtectedRoute allowed={['COOP_MANAGER']}><Shell title="Members" links={[{ label: 'Dashboard', path: '/manager' }, { label: 'Profile', path: '/profile' }]} /></ProtectedRoute>} />
      <Route path="/manager/harvests" element={<ProtectedRoute allowed={['COOP_MANAGER']}><Shell title="Harvests" links={[{ label: 'Dashboard', path: '/manager' }, { label: 'Profile', path: '/profile' }]} /></ProtectedRoute>} />
      <Route path="/buyer" element={<ProtectedRoute allowed={['BUYER']}><Shell title="Buyer Dashboard" links={[{ label: 'Profile', path: '/profile' }]} /></ProtectedRoute>} />
      <Route path="/admin" element={<ProtectedRoute allowed={['ADMIN']}><Shell title="Administrator Dashboard" links={[{ label: 'Users', path: '/admin/users' }, { label: 'Cooperatives', path: '/admin/cooperatives' }, { label: 'Crop Catalog', path: '/admin/crops' }]} /></ProtectedRoute>} />
      <Route path="/admin/users" element={<ProtectedRoute allowed={['ADMIN']}><Shell title="Users" links={[{ label: 'Dashboard', path: '/admin' }]} /></ProtectedRoute>} />
      <Route path="/admin/cooperatives" element={<ProtectedRoute allowed={['ADMIN']}><Shell title="Cooperatives" links={[{ label: 'Dashboard', path: '/admin' }]} /></ProtectedRoute>} />
      <Route path="/admin/crops" element={<ProtectedRoute allowed={['ADMIN']}><Shell title="Crop Catalog" links={[{ label: 'Dashboard', path: '/admin' }]} /></ProtectedRoute>} />
      <Route path="*" element={<Navigate to="/" replace />} />
    </Routes>
  )
}

function App() {
  return (
    <BrowserRouter>
      <AuthProvider>
        <AppRoutes />
      </AuthProvider>
    </BrowserRouter>
  )
}

export default App
