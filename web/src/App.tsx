import { BrowserRouter, Link, Navigate, Route, Routes } from 'react-router-dom'

const Shell = ({ title, links }: { title: string; links: string[] }) => (
  <div className="app-shell">
    <aside>
      <strong>TugmAni</strong>
      <nav>{links.map((link) => <Link key={link} to={`/${link.toLowerCase().replaceAll(' ', '-')}`}>{link}</Link>)}</nav>
    </aside>
    <main>
      <h1>{title}</h1>
      <section className="card"><p>Foundation dashboard shell. Application data is not implemented in this phase.</p></section>
    </main>
  </div>
)

function App() {
  return (
    <BrowserRouter>
      <Routes>
        <Route path="/" element={<Navigate to="/login" replace />} />
        <Route path="/login" element={<div className="auth"><h1>Log in</h1><button>Continue with email</button></div>} />
        <Route path="/register" element={<div className="auth"><h1>Register</h1><label><input type="checkbox" /> I consent to data processing</label><select defaultValue="FARMER"><option>FARMER</option><option>COOP_MANAGER</option><option>BUYER</option></select><button>Create account</button></div>} />
        <Route path="/forgot-password" element={<div className="auth"><h1>Reset password</h1><input type="email" placeholder="Email" /><button>Send reset link</button></div>} />
        <Route path="/pending" element={<div className="auth"><h1>Pending verification</h1><p>Your account will remain restricted until an administrator verifies it.</p></div>} />
        <Route path="/profile" element={<Shell title="Profile" links={['Profile']} />} />
        <Route path="/farmer" element={<Shell title="Farmer Dashboard" links={['Overview', 'Harvests', 'Memberships', 'Profile']} />} />
        <Route path="/manager" element={<Shell title="Cooperative Manager Dashboard" links={['Overview', 'Members', 'Harvests', 'Profile']} />} />
        <Route path="/buyer" element={<Shell title="Buyer Dashboard" links={['Overview', 'Profile']} />} />
        <Route path="/admin" element={<Shell title="Administrator Dashboard" links={['Overview', 'Users', 'Cooperatives', 'Crop Catalog']} />} />
        <Route path="*" element={<Navigate to="/login" replace />} />
      </Routes>
    </BrowserRouter>
  )
}

export default App
