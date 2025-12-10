import { Link } from 'react-router-dom'
import './Home.css'

function Home() {
  return (
    <div className="home">
      <section className="hero">
        <div className="container">
          <h1 className="hero-title">O que fazer</h1>
          <p className="hero-description">
            Você não conhece a cidade? Ou então você quer encontrar um lugar legal 
            diferente dos que você conhece, aqui é o lugar onde você vai encontrar "o que fazer"...
          </p>
        </div>
      </section>

      <section className="options">
        <div className="container">
          <div className="options-grid">
            <Link to="/locals" className="option-card">
              <div className="option-icon">📍</div>
              <h2>Locais</h2>
              <p>Encontre os melhores locais de entretenimento</p>
            </Link>

            <Link to="/events" className="option-card">
              <div className="option-icon">🎉</div>
              <h2>Eventos</h2>
              <p>Descubra eventos incríveis na sua cidade</p>
            </Link>
          </div>
        </div>
      </section>

      <section className="news">
        <div className="container">
          <h2>Portal de Notícias</h2>
          <p>Em breve...</p>
        </div>
      </section>
    </div>
  )
}

export default Home

