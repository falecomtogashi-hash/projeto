import { Link, useNavigate } from 'react-router-dom'
import { useAuth } from '../context/AuthContext'
import './Header.css'

function Header() {
  const { user, logout } = useAuth()
  const navigate = useNavigate()

  const handleLogout = () => {
    logout()
    navigate('/')
  }

  return (
    <header className="header">
      <div className="container">
        <div className="header-content">
          <Link to="/" className="logo">
            <h1>O que fazer</h1>
          </Link>
          
          <nav className="nav">
            <Link to="/locals" className="nav-link">Locais</Link>
            <Link to="/events" className="nav-link">Eventos</Link>
            
            {user ? (
              <>
                <Link to="/profile" className="nav-link">Perfil</Link>
                <button onClick={handleLogout} className="btn btn-outline">
                  Sair
                </button>
              </>
            ) : (
              <Link to="/login" className="btn btn-primary">
                Login
              </Link>
            )}
          </nav>
        </div>
      </div>
    </header>
  )
}

export default Header

