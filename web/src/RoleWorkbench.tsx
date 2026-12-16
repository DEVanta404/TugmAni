import { useCallback, useEffect, useState } from 'react'
import type { FormEvent } from 'react'
import {
  createCooperative,
  createHarvest,
  deleteHarvest,
  getAdminUsers,
  getCooperatives,
  getCrops,
  getHarvests,
  getMemberships,
  requestMembership,
  updateHarvest,
  updateMembership,
  verifyCooperative,
  verifyUser,
} from './lib/api'
import type {
  AdminUser,
  AppProfile,
  Cooperative,
  CooperativeMembership,
  Crop,
  CropCondition,
  HarvestRecord,
} from './lib/api'

function messageFor(error: unknown) {
  return error instanceof Error ? error.message : 'The request could not be completed.'
}

export function RoleWorkbench({ profile, accessToken }: { profile: AppProfile; accessToken: string }) {
  const [crops, setCrops] = useState<Crop[]>([])
  const [cooperatives, setCooperatives] = useState<Cooperative[]>([])
  const [memberships, setMemberships] = useState<CooperativeMembership[]>([])
  const [harvests, setHarvests] = useState<HarvestRecord[]>([])
  const [users, setUsers] = useState<AdminUser[]>([])
  const [harvestEdits, setHarvestEdits] = useState<Record<string, string>>({})
  const [cooperativeName, setCooperativeName] = useState('')
  const [selectedCooperative, setSelectedCooperative] = useState('')
  const [selectedCrop, setSelectedCrop] = useState('')
  const [quantityKg, setQuantityKg] = useState('')
  const [harvestDate, setHarvestDate] = useState('')
  const [condition, setCondition] = useState<CropCondition>('GOOD')
  const [remarks, setRemarks] = useState('')
  const [loading, setLoading] = useState(profile.role !== 'BUYER')
  const [busy, setBusy] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const [message, setMessage] = useState<string | null>(null)

  const loadData = useCallback(async (): Promise<boolean> => {
    try {
      if (profile.role === 'FARMER') {
        const [nextCrops, nextCooperatives, nextMemberships, nextHarvests] = await Promise.all([
          getCrops(accessToken),
          getCooperatives(accessToken),
          getMemberships(accessToken),
          getHarvests(accessToken),
        ])
        setCrops(nextCrops.filter((crop) => crop.isActive))
        setCooperatives(nextCooperatives)
        setMemberships(nextMemberships)
        setHarvests(nextHarvests)
        setHarvestEdits(Object.fromEntries(nextHarvests.map((record) => [record.id, String(record.quantityKg)])))
      } else if (profile.role === 'COOP_MANAGER') {
        const [nextCooperatives, nextMemberships, nextHarvests] = await Promise.all([
          getCooperatives(accessToken),
          getMemberships(accessToken),
          getHarvests(accessToken),
        ])
        setCooperatives(nextCooperatives)
        setMemberships(nextMemberships)
        setHarvests(nextHarvests)
      } else if (profile.role === 'ADMIN') {
        const [nextUsers, nextCooperatives] = await Promise.all([
          getAdminUsers(accessToken),
          getCooperatives(accessToken),
        ])
        setUsers(nextUsers)
        setCooperatives(nextCooperatives)
      }
      return true
    } catch (cause) {
      setError(messageFor(cause))
      return false
    } finally {
      setLoading(false)
    }
  }, [accessToken, profile.role])

  useEffect(() => {
    if (profile.role === 'BUYER') return
    void Promise.resolve().then(loadData)
  }, [loadData, profile.role])

  async function perform(action: () => Promise<unknown>, success: string) {
    setBusy(true)
    setError(null)
    setMessage(null)
    try {
      await action()
      if (await loadData()) setMessage(success)
    } catch (cause) {
      setError(messageFor(cause))
    } finally {
      setBusy(false)
    }
  }

  async function submitHarvest(event: FormEvent<HTMLFormElement>) {
    event.preventDefault()
    if (!selectedCrop || !quantityKg || !harvestDate) {
      setError('Choose a crop, quantity, and harvest date.')
      return
    }
    await perform(() => createHarvest(accessToken, {
      cropId: selectedCrop,
      ...(selectedCooperative ? { cooperativeId: selectedCooperative } : {}),
      quantityKg: Number(quantityKg),
      harvestedAt: new Date(`${harvestDate}T00:00:00`).toISOString(),
      condition,
      remarks: remarks.trim() || undefined,
    }), 'Harvest recorded.')
    setQuantityKg('')
    setRemarks('')
  }

  async function submitCooperative(event: FormEvent<HTMLFormElement>) {
    event.preventDefault()
    if (cooperativeName.trim().length < 2) {
      setError('Enter a cooperative name with at least two characters.')
      return
    }
    await perform(() => createCooperative(accessToken, cooperativeName.trim()), 'Cooperative created; it is pending verification.')
    setCooperativeName('')
  }

  if (loading) return <p role="status">Loading workspace…</p>

  return (
    <div className="workbench">
      {error && <p className="notice error" role="alert">{error}</p>}
      {message && <p className="notice success" role="status">{message}</p>}

      {profile.role === 'FARMER' && (
        <>
          <section className="card">
            <h2>Record a harvest</h2>
            <form className="work-form" onSubmit={(event) => void submitHarvest(event)}>
              <label>Crop
                <select required value={selectedCrop} onChange={(event) => setSelectedCrop(event.target.value)}>
                  <option value="">Select a crop</option>
                  {crops.map((crop) => <option key={crop.id} value={crop.id}>{crop.nameEn}</option>)}
                </select>
              </label>
              <label>Quantity (kg)
                <input type="number" min="0.01" step="0.01" required value={quantityKg} onChange={(event) => setQuantityKg(event.target.value)} />
              </label>
              <label>Harvest date
                <input type="date" required value={harvestDate} onChange={(event) => setHarvestDate(event.target.value)} />
              </label>
              <label>Condition
                <select value={condition} onChange={(event) => setCondition(event.target.value as CropCondition)}>
                  <option value="EXCELLENT">Excellent</option>
                  <option value="GOOD">Good</option>
                  <option value="FAIR">Fair</option>
                  <option value="POOR">Poor</option>
                </select>
              </label>
              <label>Cooperative (optional)
                <select value={selectedCooperative} onChange={(event) => setSelectedCooperative(event.target.value)}>
                  <option value="">Not associated</option>
                  {memberships.filter((membership) => membership.status === 'ACTIVE').map((membership) => (
                    <option key={membership.id} value={membership.cooperativeId}>{membership.cooperative.name}</option>
                  ))}
                </select>
              </label>
              <label>Remarks
                <input maxLength={2000} value={remarks} onChange={(event) => setRemarks(event.target.value)} />
              </label>
              <button type="submit" disabled={busy || crops.length === 0}>{busy ? 'Saving…' : 'Save harvest'}</button>
            </form>
          </section>
          <section className="card">
            <h2>Your harvests</h2>
            {harvests.length === 0 ? <p>No harvest records yet.</p> : harvests.map((harvest) => (
              <div className="work-item" key={harvest.id}>
                <strong>{harvest.crop?.nameEn ?? 'Crop'} · {harvest.quantityKg} kg</strong>
                <span>{new Date(harvest.harvestedAt).toLocaleDateString()} · {harvest.condition}</span>
                <form onSubmit={(event) => {
                  event.preventDefault()
                  const quantity = Number(harvestEdits[harvest.id])
                  if (quantity <= 0) {
                    setError('Quantity must be greater than zero.')
                    return
                  }
                  void perform(() => updateHarvest(accessToken, harvest.id, {
                    rowVersion: harvest.rowVersion,
                    quantityKg: quantity,
                  }), 'Harvest updated.')
                }}>
                  <label>Update quantity (kg)
                    <input type="number" min="0.01" step="0.01" value={harvestEdits[harvest.id] ?? ''} onChange={(event) => setHarvestEdits((current) => ({ ...current, [harvest.id]: event.target.value }))} />
                  </label>
                  <button disabled={busy}>Save</button>
                  <button type="button" disabled={busy} onClick={() => void perform(
                    () => deleteHarvest(accessToken, harvest.id),
                    'Harvest deleted.',
                  )}>Delete</button>
                </form>
              </div>
            ))}
          </section>
          <section className="card">
            <h2>Cooperatives</h2>
            <div className="work-list">
              {cooperatives.map((cooperative) => {
                const membership = memberships.find((item) => item.cooperativeId === cooperative.id)
                return (
                  <div className="work-item" key={cooperative.id}>
                    <strong>{cooperative.name}</strong>
                    <span>{membership?.status ?? cooperative.verificationStatus}</span>
                    {(!membership || membership.status === 'REMOVED') &&
                      cooperative.verificationStatus === 'VERIFIED' && (
                      <button disabled={busy} onClick={() => void perform(
                        () => requestMembership(accessToken, cooperative.id),
                        'Membership request sent.',
                      )}>{membership ? 'Request again' : 'Request membership'}</button>
                    )}
                  </div>
                )
              })}
            </div>
          </section>
        </>
      )}

      {profile.role === 'COOP_MANAGER' && (
        <>
          <section className="card">
            <h2>Create a cooperative</h2>
            <p>New cooperatives need administrator verification before farmers can join.</p>
            <form className="work-form" onSubmit={(event) => void submitCooperative(event)}>
              <label>Cooperative name
                <input required minLength={2} maxLength={160} value={cooperativeName} onChange={(event) => setCooperativeName(event.target.value)} />
              </label>
              <button disabled={busy}>Create cooperative</button>
            </form>
          </section>
          <section className="card">
            <h2>Your cooperatives</h2>
            {cooperatives.map((cooperative) => <p key={cooperative.id}>{cooperative.name} · {cooperative.verificationStatus}</p>)}
            {cooperatives.length === 0 && <p>No cooperatives yet.</p>}
          </section>
          <section className="card">
            <h2>Membership requests</h2>
            {memberships.filter((membership) => membership.membershipRole === 'MEMBER').map((membership) => (
              <div className="work-item" key={membership.id}>
                <strong>{membership.user?.fullName ?? membership.userId}</strong>
                <span>{membership.cooperative.name} · {membership.status}</span>
                {membership.status === 'PENDING' && <button disabled={busy} onClick={() => void perform(
                  () => updateMembership(accessToken, membership.id, 'APPROVE'),
                  'Membership approved.',
                )}>Approve</button>}
                {membership.status !== 'REMOVED' && <button disabled={busy} onClick={() => void perform(
                  () => updateMembership(accessToken, membership.id, 'REMOVE'),
                  'Membership removed.',
                )}>Remove</button>}
              </div>
            ))}
            {memberships.every((membership) => membership.membershipRole !== 'MEMBER') && <p>No member requests.</p>}
          </section>
          <section className="card">
            <h2>Cooperative harvests</h2>
            {harvests.map((harvest) => <p key={harvest.id}>{harvest.crop?.nameEn ?? 'Crop'} · {harvest.quantityKg} kg</p>)}
            {harvests.length === 0 && <p>No harvest records for your verified cooperatives.</p>}
          </section>
        </>
      )}

      {profile.role === 'ADMIN' && (
        <>
          <section className="card">
            <h2>Account verification</h2>
            {users.filter((user) => user.verificationStatus === 'PENDING').map((user) => (
              <div className="work-item" key={user.id}>
                <strong>{user.fullName}</strong>
                <span>{user.email} · {user.role}</span>
                <button disabled={busy} onClick={() => void perform(
                  () => verifyUser(accessToken, user.id, 'VERIFIED'),
                  'Account verified.',
                )}>Verify</button>
                <button disabled={busy} onClick={() => void perform(
                  () => verifyUser(accessToken, user.id, 'REJECTED'),
                  'Account rejected.',
                )}>Reject</button>
              </div>
            ))}
            {users.every((user) => user.verificationStatus !== 'PENDING') && <p>No pending accounts.</p>}
          </section>
          <section className="card">
            <h2>Cooperative verification</h2>
            {cooperatives.filter((cooperative) => cooperative.verificationStatus === 'PENDING').map((cooperative) => (
              <div className="work-item" key={cooperative.id}>
                <strong>{cooperative.name}</strong>
                <button disabled={busy} onClick={() => void perform(
                  () => verifyCooperative(accessToken, cooperative.id, 'VERIFIED'),
                  'Cooperative verified.',
                )}>Verify</button>
                <button disabled={busy} onClick={() => void perform(
                  () => verifyCooperative(accessToken, cooperative.id, 'REJECTED'),
                  'Cooperative rejected.',
                )}>Reject</button>
              </div>
            ))}
            {cooperatives.every((cooperative) => cooperative.verificationStatus !== 'PENDING') && <p>No pending cooperatives.</p>}
          </section>
        </>
      )}

      {profile.role === 'BUYER' && (
        <section className="card">
          <h2>Buyer workspace</h2>
          <p>Your account is verified. Buyer inquiries and marketplace matching are not included in this phase.</p>
        </section>
      )}
    </div>
  )
}
