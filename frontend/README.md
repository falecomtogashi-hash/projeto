# Frontend - O que fazer

Frontend desenvolvido com React, TypeScript e Vite.

## 🚀 Tecnologias

- **React 18** - Biblioteca UI
- **TypeScript** - Tipagem estática
- **Vite** - Build tool
- **React Router** - Roteamento
- **React Query** - Gerenciamento de estado servidor
- **Axios** - Cliente HTTP

## 📦 Instalação

1. Instalar dependências:
```bash
npm install
```

2. Configurar variáveis de ambiente (opcional):
```bash
# Criar arquivo .env.local
VITE_API_URL=http://localhost:3000/api
```

3. Iniciar servidor de desenvolvimento:
```bash
npm run dev
```

O servidor estará disponível em `http://localhost:5173`

## 🔧 Scripts

- `npm run dev` - Inicia servidor de desenvolvimento
- `npm run build` - Compila para produção
- `npm run preview` - Preview da build de produção
- `npm run lint` - Executa linter

## 📁 Estrutura

```
frontend/
├── src/
│   ├── components/      # Componentes reutilizáveis
│   ├── pages/          # Páginas da aplicação
│   ├── context/        # Context API (Auth, etc)
│   ├── services/       # Serviços de API
│   ├── App.tsx         # Componente principal
│   └── main.tsx        # Entry point
├── public/             # Arquivos estáticos
└── index.html         # HTML principal
```

## 🎨 Estilos

Os estilos estão organizados em:
- `index.css` - Estilos globais e variáveis CSS
- Cada componente tem seu próprio arquivo CSS quando necessário

## 🔐 Autenticação

O sistema de autenticação usa Context API e armazena o token JWT no localStorage.

