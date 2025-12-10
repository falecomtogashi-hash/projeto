# Backend - O que fazer

Backend API desenvolvido com Node.js, Express e TypeScript.

## 🚀 Tecnologias

- **Node.js** 20+
- **Express.js** - Framework web
- **TypeScript** - Tipagem estática
- **PostgreSQL** - Banco de dados
- **Redis** - Cache e sessões
- **JWT** - Autenticação stateless
- **bcrypt** - Hash de senhas
- **Nodemailer** - Envio de emails

## 📦 Instalação

1. Instalar dependências:
```bash
npm install
```

2. Configurar variáveis de ambiente:
```bash
cp .env.example .env
# Editar .env com suas configurações
```

3. Criar banco de dados PostgreSQL:
```bash
# Conectar ao PostgreSQL e executar:
createdb oquefazer
# Ou usar o schema.sql na pasta database/
```

4. Iniciar servidor de desenvolvimento:
```bash
npm run dev
```

## 🔧 Scripts

- `npm run dev` - Inicia servidor em modo desenvolvimento (com nodemon)
- `npm run build` - Compila TypeScript para JavaScript
- `npm start` - Inicia servidor em produção
- `npm run migrate` - Executa migrações do banco
- `npm run seed` - Popula banco com dados iniciais

## 📁 Estrutura

```
backend/
├── src/
│   ├── config/          # Configurações (database, redis)
│   ├── middleware/      # Middlewares (auth, validation)
│   ├── routes/          # Rotas da API
│   ├── utils/           # Funções utilitárias
│   └── server.ts        # Arquivo principal
├── dist/                # Código compilado (gerado)
├── uploads/             # Uploads de imagens
└── package.json
```

## 🔐 Variáveis de Ambiente

Veja `.env.example` para todas as variáveis necessárias.

## 📡 Endpoints

- `GET /api/health` - Health check
- `POST /api/auth/register` - Registrar usuário
- `POST /api/auth/login` - Login
- `POST /api/auth/verify-email` - Verificar email
- `POST /api/auth/forgot-password` - Solicitar recuperação
- `POST /api/auth/reset-password` - Redefinir senha
- `GET /api/auth/me` - Obter usuário atual

## 🗄️ Banco de Dados

Execute o schema SQL em `../database/schema.sql` para criar todas as tabelas.

