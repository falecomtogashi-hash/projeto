# 🚀 Guia de Setup - O que fazer

Este guia vai te ajudar a configurar o projeto do zero.

## 📋 Pré-requisitos

Antes de começar, certifique-se de ter instalado:

- **Node.js** 20+ ([Download](https://nodejs.org/))
- **PostgreSQL** 15+ ([Download](https://www.postgresql.org/download/))
- **Redis** 7+ ([Download](https://redis.io/download))
- **Git** ([Download](https://git-scm.com/))

## 🔧 Passo a Passo

### 1. Clonar/Configurar o Repositório

Se você já tem o código, pule para o passo 2.

```bash
# Se for clonar de um repositório
git clone <url-do-repositorio>
cd oquefazer
```

### 2. Instalar Dependências

```bash
# Instalar dependências do backend e frontend
npm run install:all

# Ou manualmente:
cd backend && npm install
cd ../frontend && npm install
```

### 3. Configurar PostgreSQL

#### 3.1 Criar Banco de Dados

```bash
# Conectar ao PostgreSQL
psql -U postgres

# Criar banco de dados
CREATE DATABASE oquefazer;

# Sair do psql
\q
```

#### 3.2 Executar Schema SQL

```bash
# Executar o schema SQL
psql -U postgres -d oquefazer -f database/schema.sql

# Ou copiar e colar o conteúdo de database/schema.sql no psql
```

### 4. Configurar Redis

#### Windows:
```bash
# Baixar e instalar Redis para Windows
# Ou usar WSL (Windows Subsystem for Linux)
```

#### Linux/Mac:
```bash
# Iniciar Redis
redis-server

# Verificar se está rodando
redis-cli ping
# Deve retornar: PONG
```

### 5. Configurar Variáveis de Ambiente

#### Backend:

```bash
cd backend

# Copiar arquivo de exemplo
# Windows:
copy env.example.txt .env

# Linux/Mac:
cp env.example.txt .env
```

Edite o arquivo `.env` com suas configurações:

```env
# Servidor
NODE_ENV=development
PORT=3000

# Banco de Dados PostgreSQL
DB_HOST=localhost
DB_PORT=5432
DB_NAME=oquefazer
DB_USER=postgres
DB_PASSWORD=sua_senha_aqui

# Redis
REDIS_HOST=localhost
REDIS_PORT=6379
REDIS_PASSWORD=

# JWT (GERE UMA CHAVE SEGURA!)
JWT_SECRET=gerar_uma_chave_secreta_aleatoria_aqui
JWT_EXPIRES_IN=7d

# Email (configurar depois)
EMAIL_SERVICE=sendgrid
SENDGRID_API_KEY=sua_chave_sendgrid
EMAIL_FROM=noreply@oquefazer.com.br

# Frontend URL
FRONTEND_URL=http://localhost:5173
```

**⚠️ IMPORTANTE:** Gere uma chave JWT segura:
```bash
# No Node.js:
node -e "console.log(require('crypto').randomBytes(64).toString('hex'))"
```

#### Frontend (Opcional):

```bash
cd frontend

# Criar arquivo .env.local (opcional)
echo "VITE_API_URL=http://localhost:3000/api" > .env.local
```

### 6. Iniciar Servidores

#### Opção 1: Terminal Separado (Recomendado)

**Terminal 1 - Backend:**
```bash
cd backend
npm run dev
```

**Terminal 2 - Frontend:**
```bash
cd frontend
npm run dev
```

#### Opção 2: Usando Process Manager (PM2)

```bash
# Instalar PM2 globalmente
npm install -g pm2

# Iniciar backend
cd backend
pm2 start npm --name "backend" -- run dev

# Iniciar frontend (em outro terminal)
cd frontend
pm2 start npm --name "frontend" -- run dev
```

### 7. Verificar se Está Funcionando

1. **Backend:** Acesse http://localhost:3000/api/health
   - Deve retornar: `{"status":"ok","message":"API O que fazer está funcionando!"}`

2. **Frontend:** Acesse http://localhost:5173
   - Deve abrir a página inicial

## 🧪 Testar o Sistema

### 1. Criar um Usuário

1. Acesse http://localhost:5173/register
2. Preencha o formulário
3. Clique em "Criar Conta"
4. Verifique seu email (se configurado) ou verifique no banco de dados

### 2. Verificar Email (se não configurou email ainda)

```sql
-- Conectar ao PostgreSQL
psql -U postgres -d oquefazer

-- Ver token de verificação
SELECT u.email, ev.token, ev.expires_at 
FROM users u 
JOIN email_verifications ev ON u.id = ev.user_id 
WHERE u.email = 'seu@email.com';

-- Marcar como verificado manualmente (para testes)
UPDATE users SET email_verified = true WHERE email = 'seu@email.com';
```

### 3. Fazer Login

1. Acesse http://localhost:5173/login
2. Use o email e senha cadastrados
3. Deve redirecionar para a página inicial

## 🐛 Solução de Problemas

### Erro: "Cannot connect to PostgreSQL"

- Verifique se o PostgreSQL está rodando
- Confirme as credenciais no `.env`
- Teste a conexão: `psql -U postgres -h localhost`

### Erro: "Cannot connect to Redis"

- Verifique se o Redis está rodando: `redis-cli ping`
- Confirme a porta no `.env` (padrão: 6379)

### Erro: "Port already in use"

- Backend: Mude a porta no `.env` (ex: `PORT=3001`)
- Frontend: Mude no `vite.config.ts`

### Erro: "Module not found"

- Execute `npm install` novamente
- Delete `node_modules` e `package-lock.json` e reinstale

### Email não está sendo enviado

- Configure SendGrid ou SMTP no `.env`
- Para desenvolvimento, você pode marcar emails como verificados manualmente no banco

## 📚 Próximos Passos

Após o setup estar funcionando:

1. ✅ Sistema de autenticação básico funcionando
2. ⏭️ Implementar cadastro de locais
3. ⏭️ Implementar cadastro de eventos
4. ⏭️ Implementar sistema de busca
5. ⏭️ Implementar sistema de avaliações

Consulte o [ROADMAP.md](docs/ROADMAP.md) para ver todas as etapas.

## 🔗 Links Úteis

- [Documentação da API](docs/API.md)
- [Roadmap de Desenvolvimento](docs/ROADMAP.md)
- [Análise de Tecnologias](docs/TECNOLOGIAS.md)
- [Schema do Banco de Dados](database/schema.sql)

## 💡 Dicas

- Use um gerenciador de banco de dados visual como **pgAdmin** ou **DBeaver**
- Para desenvolvimento, você pode usar **Postman** ou **Insomnia** para testar a API
- Configure hot-reload no seu editor (VS Code recomenda extensões: ESLint, Prettier)

---

**Problemas?** Consulte a documentação ou abra uma issue no repositório.

