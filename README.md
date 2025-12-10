# O que fazer - Sistema de Entretenimento em Cidades do Brasil

## 📋 Índice
1. [Visão Geral](#visão-geral)
2. [Análise de Tecnologias](#análise-de-tecnologias)
3. [Arquitetura do Sistema](#arquitetura-do-sistema)
4. [Estrutura de Banco de Dados](#estrutura-de-banco-de-dados)
5. [Funcionalidades Detalhadas](#funcionalidades-detalhadas)
6. [Etapas de Desenvolvimento](#etapas-de-desenvolvimento)
7. [Requisitos Técnicos](#requisitos-técnicos)

## 📚 Documentação Complementar

Para informações mais detalhadas, consulte os documentos específicos:

- **[🚀 Guia de Setup](SETUP.md)** - Instruções completas para configurar o projeto
- **[📊 Análise de Tecnologias Detalhada](docs/TECNOLOGIAS.md)** - Comparação completa entre stacks, custos, escalabilidade
- **[🗄️ Schema do Banco de Dados](database/schema.sql)** - Script SQL completo com todas as tabelas
- **[🔌 Documentação da API](docs/API.md)** - Endpoints, requisições e respostas da API
- **[🗺️ Roadmap de Desenvolvimento](docs/ROADMAP.md)** - Timeline detalhada com checklist de tarefas

## 🏗️ Estrutura do Projeto

O projeto está organizado da seguinte forma:

```
oquefazer/
├── backend/              # API Node.js + Express + TypeScript
│   ├── src/
│   │   ├── config/      # Configurações (database, redis)
│   │   ├── middleware/  # Middlewares (auth, validation)
│   │   ├── routes/      # Rotas da API
│   │   ├── utils/       # Funções utilitárias
│   │   └── server.ts    # Arquivo principal
│   └── package.json
│
├── frontend/            # Aplicação React + TypeScript
│   ├── src/
│   │   ├── components/  # Componentes reutilizáveis
│   │   ├── pages/       # Páginas da aplicação
│   │   ├── context/     # Context API (Auth)
│   │   ├── services/    # Serviços de API
│   │   └── App.tsx      # Componente principal
│   └── package.json
│
├── database/            # Scripts de banco de dados
│   └── schema.sql       # Schema completo
│
└── docs/                # Documentação
    ├── API.md
    ├── TECNOLOGIAS.md
    └── ROADMAP.md
```

## ⚡ Início Rápido

1. **Instalar dependências:**
   ```bash
   npm run install:all
   ```

2. **Configurar banco de dados:**
   - Criar banco PostgreSQL: `createdb oquefazer`
   - Executar schema: `psql -U postgres -d oquefazer -f database/schema.sql`

3. **Configurar variáveis de ambiente:**
   - Backend: Copiar `backend/env.example.txt` para `backend/.env` e configurar
   - Frontend: (Opcional) Criar `frontend/.env.local`

4. **Iniciar servidores:**
   ```bash
   # Terminal 1 - Backend
   cd backend && npm run dev

   # Terminal 2 - Frontend
   cd frontend && npm run dev
   ```

5. **Acessar:**
   - Frontend: http://localhost:5173
   - Backend API: http://localhost:3000/api/health

Para instruções detalhadas, consulte o [Guia de Setup](SETUP.md).

---

## 🎯 Visão Geral

**"O que fazer"** é uma plataforma web responsiva desenvolvida para ajudar usuários a encontrar entretenimento em cidades do Brasil. O sistema permite que empreendedores cadastrem locais e eventos, enquanto usuários podem buscar, avaliar e favoritar essas opções de entretenimento.

### Características Principais
- ✅ Totalmente responsivo (mobile-first)
- ✅ Sistema de autenticação e autorização
- ✅ Gestão de perfis (Usuário e Empreendedor)
- ✅ Cadastro e gerenciamento de Locais e Eventos
- ✅ Sistema de avaliações (NPS e CSAT)
- ✅ Sistema de favoritos
- ✅ Busca avançada com filtros
- ✅ Integração com Google Maps

---

## 🔧 Análise de Tecnologias

### Análise da Sugestão Inicial (HTML5, CSS3, JavaScript, PHP, MySQL)

**Vantagens:**
- ✅ Stack tradicional e amplamente conhecida
- ✅ Hospedagem acessível
- ✅ PHP tem boa integração com MySQL
- ✅ Fácil deploy em servidores compartilhados

**Desvantagens para Alta Escalabilidade:**
- ⚠️ PHP tradicional pode ter limitações com muitas requisições simultâneas
- ⚠️ Sessões PHP podem ser um gargalo com muitos usuários
- ⚠️ Necessário implementar cache manualmente
- ⚠️ Gerenciamento de estado mais complexo

### Recomendação: Stack Moderna e Escalável

Considerando que o sistema terá **inúmeros usuários logando e deslogando o tempo todo**, recomendo uma das seguintes abordagens:

#### **Opção 1: Stack Moderna Full-Stack (RECOMENDADA)**
```
Frontend: React.js / Next.js + TypeScript
Backend: Node.js + Express.js + TypeScript
Banco de Dados: PostgreSQL ou MySQL 8.0+
Cache: Redis (para sessões e cache)
Autenticação: JWT (JSON Web Tokens)
Upload de Imagens: AWS S3 / Cloudinary / Local Storage
Email: SendGrid / AWS SES / Nodemailer
```

**Vantagens:**
- ✅ JavaScript em todo o stack (menos contexto switching)
- ✅ JWT permite autenticação stateless (escalável)
- ✅ Redis para sessões e cache (muito rápido)
- ✅ React/Next.js excelente para interfaces responsivas
- ✅ TypeScript adiciona segurança de tipos
- ✅ Fácil escalar horizontalmente
- ✅ Boa performance com muitos usuários simultâneos

#### **Opção 2: Stack PHP Moderna (Se preferir PHP)**
```
Frontend: React.js / Vue.js
Backend: PHP 8.1+ com Laravel ou Symfony
Banco de Dados: MySQL 8.0+ ou PostgreSQL
Cache: Redis
Autenticação: Laravel Sanctum / JWT
Upload: AWS S3 / Cloudinary
Email: Laravel Mail / SendGrid
```

**Vantagens:**
- ✅ Mantém PHP (se já tem conhecimento)
- ✅ Laravel/Symfony são frameworks maduros e escaláveis
- ✅ Boa comunidade e documentação
- ✅ Pode usar React no frontend

#### **Opção 3: Stack Tradicional Otimizada (Se orçamento limitado)**
```
Frontend: HTML5, CSS3, JavaScript (Vanilla ou jQuery)
Backend: PHP 8.1+ com PDO
Banco de Dados: MySQL 8.0+
Cache: Memcached ou Redis
Sessões: Redis ou Banco de Dados
Upload: Local com otimização de imagens
Email: PHPMailer com SMTP
```

**Vantagens:**
- ✅ Custo de hospedagem menor
- ✅ Stack simples
- ✅ Fácil manutenção

**Desvantagens:**
- ⚠️ Requer mais otimização manual
- ⚠️ Escalabilidade limitada sem investimento em infraestrutura

### 🎯 Recomendação Final

**Para um sistema que precisa escalar bem com muitos usuários simultâneos, recomendo a Opção 1 (Node.js + React + PostgreSQL + Redis).**

**Se o orçamento for limitado inicialmente, comece com a Opção 3 e planeje migração futura.**

---

## 🏗️ Arquitetura do Sistema

### Estrutura de Diretórios Proposta

```
oquefazer/
├── frontend/                 # Aplicação Frontend
│   ├── public/
│   ├── src/
│   │   ├── components/      # Componentes reutilizáveis
│   │   ├── pages/          # Páginas da aplicação
│   │   ├── services/       # Serviços de API
│   │   ├── hooks/          # Custom hooks
│   │   ├── context/        # Context API (autenticação, etc)
│   │   ├── utils/          # Funções utilitárias
│   │   └── styles/         # Estilos globais
│   ├── package.json
│   └── ...
│
├── backend/                 # Aplicação Backend
│   ├── src/
│   │   ├── controllers/    # Controladores
│   │   ├── models/         # Modelos de dados
│   │   ├── routes/         # Rotas da API
│   │   ├── middleware/     # Middlewares (auth, validação)
│   │   ├── services/       # Lógica de negócio
│   │   ├── utils/          # Utilitários
│   │   ├── config/         # Configurações
│   │   └── uploads/        # Upload de imagens
│   ├── package.json
│   └── ...
│
├── database/                # Scripts de banco de dados
│   ├── migrations/         # Migrações
│   ├── seeds/              # Dados iniciais
│   └── schema.sql          # Schema completo
│
└── docs/                    # Documentação
    ├── api.md              # Documentação da API
    └── database.md         # Documentação do banco
```

### Fluxo de Autenticação

```
1. Usuário faz login → Backend valida credenciais
2. Backend gera JWT token → Retorna para frontend
3. Frontend armazena token (localStorage/sessionStorage)
4. Todas as requisições incluem token no header
5. Backend valida token em cada requisição
6. Redis armazena tokens ativos (opcional, para logout)
```

---

## 🗄️ Estrutura de Banco de Dados

### Diagrama de Entidades

```
┌─────────────┐
│   users     │ (Usuários e Empreendedores)
└─────────────┘
      │
      ├───┐
      │   │
      ▼   ▼
┌─────────────┐  ┌─────────────┐
│   locals    │  │   events    │
└─────────────┘  └─────────────┘
      │                │
      │                │
      ▼                ▼
┌─────────────┐  ┌─────────────┐
│local_reviews│  │event_reviews│
└─────────────┘  └─────────────┘
      │                │
      │                │
      ▼                ▼
┌─────────────┐  ┌─────────────┐
│user_favorites│ │user_favorites│
│   (locals)   │ │   (events)   │
└─────────────┘  └─────────────┘
```

### Tabelas Detalhadas

#### 1. `users` - Usuários e Empreendedores
```sql
- id (INT, PK, AUTO_INCREMENT)
- name (VARCHAR(255), NOT NULL)
- email (VARCHAR(255), UNIQUE, NOT NULL)
- phone (VARCHAR(20))
- birth_date (DATE)
- profile_photo (VARCHAR(500)) -- URL da imagem
- password_hash (VARCHAR(255), NOT NULL)
- user_type (ENUM('user', 'entrepreneur'), NOT NULL)
- email_verified (BOOLEAN, DEFAULT FALSE)
- email_verification_token (VARCHAR(255))
- password_reset_token (VARCHAR(255))
- password_reset_expires (DATETIME)
- created_at (TIMESTAMP)
- updated_at (TIMESTAMP)
- active (BOOLEAN, DEFAULT TRUE)
```

#### 2. `locals` - Locais Cadastrados
```sql
- id (INT, PK, AUTO_INCREMENT)
- entrepreneur_id (INT, FK -> users.id)
- name (VARCHAR(255), NOT NULL)
- street (VARCHAR(255))
- number (VARCHAR(50))
- neighborhood (VARCHAR(255))
- city (VARCHAR(255), NOT NULL)
- state (VARCHAR(2), NOT NULL)
- latitude (DECIMAL(10,8)) -- Para Google Maps
- longitude (DECIMAL(11,8)) -- Para Google Maps
- phone (VARCHAR(20))
- email (VARCHAR(255))
- website (VARCHAR(500))
- instagram (VARCHAR(255))
- facebook (VARCHAR(500))
- youtube (VARCHAR(500))
- twitter (VARCHAR(255))
- highlight_photo (VARCHAR(500))
- description (TEXT)
- created_at (TIMESTAMP)
- updated_at (TIMESTAMP)
- active (BOOLEAN, DEFAULT TRUE)
```

#### 3. `local_operating_hours` - Horários de Funcionamento
```sql
- id (INT, PK, AUTO_INCREMENT)
- local_id (INT, FK -> locals.id)
- day_of_week (TINYINT) -- 0=Domingo, 1=Segunda, etc
- open_time (TIME)
- close_time (TIME)
- is_closed (BOOLEAN, DEFAULT FALSE)
```

#### 4. `local_types` - Tipos de Local
```sql
- id (INT, PK, AUTO_INCREMENT)
- local_id (INT, FK -> locals.id)
- type (ENUM('Bar', 'Casa de Show', 'Balada', 'Musica Ao Vivo', 
             'Restaurante', 'Café', 'Esportes'))
```

#### 5. `local_photos` - Fotos Auxiliares do Local
```sql
- id (INT, PK, AUTO_INCREMENT)
- local_id (INT, FK -> locals.id)
- photo_url (VARCHAR(500), NOT NULL)
- display_order (INT, DEFAULT 0)
```

#### 6. `events` - Eventos Cadastrados
```sql
- id (INT, PK, AUTO_INCREMENT)
- entrepreneur_id (INT, FK -> users.id)
- local_id (INT, FK -> locals.id, NULLABLE) -- Pode ser evento sem local
- name (VARCHAR(255), NOT NULL)
- street (VARCHAR(255))
- number (VARCHAR(50))
- neighborhood (VARCHAR(255))
- city (VARCHAR(255), NOT NULL)
- state (VARCHAR(2), NOT NULL)
- latitude (DECIMAL(10,8))
- longitude (DECIMAL(11,8))
- phone (VARCHAR(20))
- email (VARCHAR(255))
- event_date (DATE) -- Para evento único
- is_recurring (BOOLEAN, DEFAULT FALSE)
- start_time (TIME)
- end_time (TIME)
- ticket_link (VARCHAR(500))
- website (VARCHAR(500))
- instagram (VARCHAR(255))
- facebook (VARCHAR(500))
- tiktok (VARCHAR(255))
- youtube (VARCHAR(500))
- twitter (VARCHAR(255))
- highlight_photo (VARCHAR(500))
- description (TEXT)
- created_at (TIMESTAMP)
- updated_at (TIMESTAMP)
- active (BOOLEAN, DEFAULT TRUE)
```

#### 7. `event_recurring_days` - Dias Recorrentes do Evento
```sql
- id (INT, PK, AUTO_INCREMENT)
- event_id (INT, FK -> events.id)
- day_of_week (TINYINT) -- 0=Domingo, 1=Segunda, etc
```

#### 8. `event_types` - Tipos de Evento
```sql
- id (INT, PK, AUTO_INCREMENT)
- event_id (INT, FK -> events.id)
- type (VARCHAR(100)) -- Show, Musica Ao Vivo, Almoço, etc
```

#### 9. `local_reviews` - Avaliações de Locais
```sql
- id (INT, PK, AUTO_INCREMENT)
- local_id (INT, FK -> locals.id)
- user_id (INT, FK -> users.id)
- nps_score (TINYINT) -- 0 a 10
- service_satisfaction (TINYINT) -- 1 a 5 (estrelas)
- environment_satisfaction (TINYINT) -- 1 a 5
- sound_system_satisfaction (TINYINT, NULLABLE) -- 1 a 5 ou NULL
- lighting_satisfaction (TINYINT, NULLABLE) -- 1 a 5 ou NULL
- food_satisfaction (TINYINT, NULLABLE) -- 1 a 5 ou NULL
- drinks_satisfaction (TINYINT, NULLABLE) -- 1 a 5 ou NULL
- security_satisfaction (TINYINT) -- 1 a 5
- cleanliness_satisfaction (TINYINT) -- 1 a 5
- comments (VARCHAR(500))
- created_at (TIMESTAMP)
- updated_at (TIMESTAMP)
```

#### 10. `event_reviews` - Avaliações de Eventos
```sql
- id (INT, PK, AUTO_INCREMENT)
- event_id (INT, FK -> events.id)
- user_id (INT, FK -> users.id)
- nps_score (TINYINT) -- 0 a 10
- organization_satisfaction (TINYINT) -- 1 a 5
- cleanliness_satisfaction (TINYINT) -- 1 a 5
- security_satisfaction (TINYINT) -- 1 a 5
- comments (VARCHAR(500))
- created_at (TIMESTAMP)
- updated_at (TIMESTAMP)
```

#### 11. `user_favorites` - Favoritos do Usuário
```sql
- id (INT, PK, AUTO_INCREMENT)
- user_id (INT, FK -> users.id)
- favorite_type (ENUM('local', 'event'))
- favorite_id (INT) -- ID do local ou evento
- created_at (TIMESTAMP)
- UNIQUE KEY (user_id, favorite_type, favorite_id)
```

#### 12. `cities` - Cidades do Brasil (Tabela de Referência)
```sql
- id (INT, PK, AUTO_INCREMENT)
- name (VARCHAR(255), NOT NULL)
- state (VARCHAR(2), NOT NULL)
- state_name (VARCHAR(100), NOT NULL)
- INDEX (name, state)
```

#### 13. `email_verifications` - Controle de Verificação de Email
```sql
- id (INT, PK, AUTO_INCREMENT)
- user_id (INT, FK -> users.id)
- token (VARCHAR(255), UNIQUE)
- expires_at (DATETIME)
- verified_at (DATETIME, NULLABLE)
```

---

## 📱 Funcionalidades Detalhadas

### 1. Sistema de Autenticação

#### 1.1 Cadastro de Usuário
- **Campos obrigatórios:**
  - Nome
  - E-mail (único, validação de formato)
  - Celular (validação de formato brasileiro)
  - Data de Nascimento (validação de idade mínima)
  - Senha (mínimo 8 caracteres, com validação de força)
  - Upload de Foto de Perfil (opcional, max 5MB, formatos: JPG, PNG)

- **Fluxo:**
  1. Usuário preenche formulário
  2. Validação de dados no frontend e backend
  3. Hash da senha (bcrypt/argon2)
  4. Geração de token de verificação de email
  5. Envio de email com link de confirmação
  6. Usuário clica no link → Email verificado
  7. Redirecionamento para login

#### 1.2 Cadastro de Empreendedor
- **Campos obrigatórios:** (mesmos do usuário)
- **Fluxo:** (mesmo do usuário, mas com `user_type = 'entrepreneur'`)

#### 1.3 Login
- **Campos:** E-mail e Senha
- **Fluxo:**
  1. Validação de credenciais
  2. Verificação se email foi confirmado
  3. Geração de JWT token
  4. Retorno do token + dados do usuário
  5. Armazenamento do token no frontend
  6. Redirecionamento baseado no tipo de usuário

#### 1.4 Recuperação de Senha
- **Fluxo:**
  1. Usuário informa email
  2. Geração de token único com expiração (1 hora)
  3. Envio de email com link de recuperação
  4. Usuário clica no link → Página de redefinição
  5. Nova senha é definida
  6. Token é invalidado

#### 1.5 Perfil do Usuário
- **Visualização:** Todos os dados cadastrados
- **Edição:** Permitida para todos os campos (exceto email)
- **Favoritos:** Lista de locais e eventos favoritados
- **Avaliações:** Histórico de avaliações realizadas

#### 1.6 Perfil do Empreendedor
- **Visualização:** Todos os dados cadastrados
- **Edição:** Permitida para todos os campos
- **Gerenciamento de Locais:** Lista, criar, editar, desativar
- **Gerenciamento de Eventos:** Lista, criar, editar, desativar

### 2. Cadastro de Locais

#### 2.1 Formulário de Cadastro
- **Campos obrigatórios:**
  - Nome do Local
  - Endereço (integração Google Maps)
  - Cidade (autocomplete com lista de cidades do Brasil)
  - Horário de Funcionamento (checkbox dias da semana + horários)
  - Tipo do Local (múltipla seleção)
  - Foto de Destaque (1 imagem, max 5MB)
  - Fotos Auxiliares (4 imagens, max 5MB cada)

- **Campos opcionais:**
  - Website, Instagram, Facebook, Youtube, X
  - Telefone, E-mail
  - Descrição

#### 2.2 Validações
- Endereço deve ter latitude/longitude válidas
- Cidade deve existir na tabela de cidades
- Pelo menos um dia de funcionamento
- Pelo menos um tipo de local
- Foto de destaque obrigatória

#### 2.3 Gerenciamento
- Lista de todos os locais do empreendedor
- Edição completa
- Desativação (não deleta, apenas oculta)
- Visualização pública

### 3. Cadastro de Eventos

#### 3.1 Formulário de Cadastro
- **Campos obrigatórios:**
  - Nome do Evento
  - Local (autocomplete com locais cadastrados)
  - Data do Evento OU Dias Recorrentes
  - Horário (início e fim)
  - Tipo de Evento (múltipla seleção)
  - Foto de Destaque (1 imagem, max 5MB)

- **Campos opcionais:**
  - Website, Instagram, Facebook, TikTok, Youtube, X
  - Telefone, E-mail
  - Link de Ingressos
  - Descrição

#### 3.2 Validações
- Se selecionar local existente, preenche endereço automaticamente
- Data única OU dias recorrentes (não ambos)
- Pelo menos um tipo de evento
- Foto de destaque obrigatória

### 4. Sistema de Avaliações

#### 4.1 Avaliação de Locais
- **Questões:**
  1. NPS (0-10): Ícones clicáveis
  2. CSAT Atendimento (1-5): Estrelas
  3. CSAT Ambiente (1-5): Estrelas
  4. CSAT Sistema de Som (1-5 ou N/A): Estrelas
  5. CSAT Iluminação (1-5 ou N/A): Estrelas
  6. CSAT Comidas (1-5 ou N/A): Estrelas
  7. CSAT Bebidas (1-5 ou N/A): Estrelas
  8. CSAT Segurança (1-5): Estrelas
  9. CSAT Limpeza (1-5): Estrelas
  10. Observações (máx 500 caracteres)

- **Exibição:**
  - Média de cada questão
  - Total de avaliações
  - Lista de comentários (nome do usuário + comentário)

#### 4.2 Avaliação de Eventos
- **Questões:**
  1. NPS (0-10): Ícones clicáveis
  2. CSAT Organização (1-5): Estrelas
  3. CSAT Limpeza (1-5): Estrelas
  4. CSAT Segurança (1-5): Estrelas
  5. Observações (máx 500 caracteres)

### 5. Sistema de Busca

#### 5.1 Busca de Locais
- **Filtros:**
  - Cidade (dropdown com cidades cadastradas)
  - Bairro (dropdown com bairros da cidade selecionada)
  - Tipo do Local (checkbox múltipla seleção)
  - Nome do Local (busca textual)

- **Resultados:**
  - Grid/Lista responsiva
  - Miniatura da foto de destaque
  - Nome do local
  - Horário de funcionamento
  - Botão "Ver Detalhes"
  - Botão "Abrir no Maps"

#### 5.2 Busca de Eventos
- **Filtros:**
  - Cidade (dropdown)
  - Bairro (dropdown)
  - Tipo de Evento (checkbox múltipla seleção)
  - Nome do Evento (busca textual)

- **Resultados:**
  - Grid/Lista responsiva
  - Miniatura da foto de destaque
  - Nome do evento
  - Data e horário
  - Botão "Ver Detalhes"
  - Botão "Abrir no Maps"

### 6. Página Inicial

#### 6.1 Layout
- **Header:**
  - Logo "O que fazer"
  - Menu: Locais | Eventos
  - Botão Login (se não logado) OU Perfil + Logout (se logado)

- **Hero Section:**
  - Título: "O que fazer"
  - Descrição breve
  - Dois cards grandes: "Locais" e "Eventos"

- **Portal de Notícias:**
  - Área para banners
  - Destaques
  - Notícias/Artigos (futuro)

### 7. Páginas Públicas

#### 7.1 Página de Local
- **Informações:**
  - Galeria de fotos (destaque + auxiliares)
  - Nome, endereço completo
  - Horários de funcionamento
  - Tipos de local
  - Redes sociais
  - Contatos
  - Descrição
  - Mapa (Google Maps embed)

- **Ações:**
  - Botão Favoritar (se logado)
  - Botão Compartilhar
  - Botão Avaliar (se logado)

- **Avaliações:**
  - Médias de cada questão
  - Lista de comentários
  - Formulário de avaliação (se logado)

#### 7.2 Página de Evento
- **Informações:**
  - Foto de destaque
  - Nome, data/horário
  - Local do evento (com link)
  - Tipos de evento
  - Redes sociais
  - Contatos
  - Link de ingressos
  - Descrição
  - Mapa (se tiver endereço)

- **Ações:**
  - Botão Favoritar (se logado)
  - Botão Compartilhar
  - Botão Avaliar (se logado)

- **Avaliações:**
  - Médias de cada questão
  - Lista de comentários
  - Formulário de avaliação (se logado)

---

## 🚀 Etapas de Desenvolvimento

### Fase 1: Setup e Infraestrutura (Semana 1-2)
- [ ] Configuração do ambiente de desenvolvimento
- [ ] Setup do repositório Git
- [ ] Configuração do banco de dados
- [ ] Criação das tabelas (migrations)
- [ ] Setup do backend (API)
- [ ] Setup do frontend
- [ ] Configuração de variáveis de ambiente
- [ ] Integração com serviço de email
- [ ] Configuração de upload de imagens

### Fase 2: Autenticação e Perfis (Semana 3-4)
- [ ] Sistema de cadastro de usuário
- [ ] Sistema de cadastro de empreendedor
- [ ] Sistema de login (JWT)
- [ ] Verificação de email
- [ ] Recuperação de senha
- [ ] Página de perfil (visualização)
- [ ] Página de perfil (edição)
- [ ] Middleware de autenticação
- [ ] Middleware de autorização (empreendedor vs usuário)

### Fase 3: Cadastro de Locais (Semana 5-6)
- [ ] Formulário de cadastro de local
- [ ] Integração com Google Maps API
- [ ] Autocomplete de cidades
- [ ] Sistema de horários de funcionamento
- [ ] Upload de fotos (destaque + auxiliares)
- [ ] Validações de formulário
- [ ] Lista de locais do empreendedor
- [ ] Edição de local
- [ ] Desativação de local

### Fase 4: Cadastro de Eventos (Semana 7-8)
- [ ] Formulário de cadastro de evento
- [ ] Autocomplete de locais
- [ ] Sistema de data única vs recorrente
- [ ] Upload de foto de destaque
- [ ] Validações de formulário
- [ ] Lista de eventos do empreendedor
- [ ] Edição de evento
- [ ] Desativação de evento

### Fase 5: Sistema de Busca (Semana 9-10)
- [ ] Página de busca de locais
- [ ] Filtros de busca (cidade, bairro, tipo, nome)
- [ ] Página de busca de eventos
- [ ] Filtros de busca (cidade, bairro, tipo, nome)
- [ ] Paginação de resultados
- [ ] Ordenação de resultados
- [ ] Performance (índices no banco, cache)

### Fase 6: Páginas Públicas (Semana 11-12)
- [ ] Página pública de local
- [ ] Página pública de evento
- [ ] Integração Google Maps (embed)
- [ ] Galeria de fotos
- [ ] Layout responsivo e elegante
- [ ] Botão de compartilhamento

### Fase 7: Sistema de Favoritos (Semana 13)
- [ ] API de favoritar/desfavoritar
- [ ] Botão de favorito nas páginas públicas
- [ ] Lista de favoritos no perfil
- [ ] Indicador visual de favoritado

### Fase 8: Sistema de Avaliações (Semana 14-15)
- [ ] Formulário de avaliação de local
- [ ] Formulário de avaliação de evento
- [ ] Componentes de NPS (0-10)
- [ ] Componentes de CSAT (estrelas 1-5)
- [ ] Cálculo de médias
- [ ] Exibição de avaliações nas páginas públicas
- [ ] Lista de comentários
- [ ] Validações (1 avaliação por usuário por local/evento)

### Fase 9: Página Inicial e Navegação (Semana 16)
- [ ] Design da página inicial
- [ ] Hero section
- [ ] Cards de navegação (Locais/Eventos)
- [ ] Portal de notícias (estrutura básica)
- [ ] Menu de navegação responsivo
- [ ] Header com login/perfil

### Fase 10: Refinamentos e Otimizações (Semana 17-18)
- [ ] Testes de responsividade (mobile, tablet, desktop)
- [ ] Otimização de imagens
- [ ] Cache de consultas frequentes
- [ ] Performance (lazy loading, paginação)
- [ ] SEO básico
- [ ] Tratamento de erros
- [ ] Validações de segurança
- [ ] Testes de carga

### Fase 11: Deploy e Produção (Semana 19-20)
- [ ] Configuração de ambiente de produção
- [ ] Deploy do backend
- [ ] Deploy do frontend
- [ ] Configuração de domínio
- [ ] SSL/HTTPS
- [ ] Backup automático do banco
- [ ] Monitoramento
- [ ] Documentação final

---

## 🔒 Requisitos Técnicos

### Segurança
- ✅ Hash de senhas (bcrypt/argon2)
- ✅ JWT com expiração
- ✅ Validação de inputs (frontend e backend)
- ✅ Proteção contra SQL Injection (prepared statements)
- ✅ Proteção contra XSS
- ✅ CORS configurado
- ✅ Rate limiting nas APIs
- ✅ Validação de uploads (tipo, tamanho)
- ✅ Sanitização de dados

### Performance
- ✅ Índices no banco de dados
- ✅ Cache de consultas frequentes (Redis)
- ✅ Otimização de imagens (compressão, thumbnails)
- ✅ Lazy loading de imagens
- ✅ Paginação de resultados
- ✅ CDN para assets estáticos (futuro)

### Responsividade
- ✅ Mobile-first design
- ✅ Breakpoints: 320px, 768px, 1024px, 1440px
- ✅ Touch-friendly (botões grandes, espaçamento adequado)
- ✅ Testes em dispositivos reais

### Acessibilidade
- ✅ Semântica HTML5
- ✅ ARIA labels
- ✅ Contraste adequado
- ✅ Navegação por teclado
- ✅ Alt text em imagens

### Integrações
- ✅ Google Maps API (geocoding, embed)
- ✅ Serviço de email (SendGrid/AWS SES)
- ✅ Storage de imagens (AWS S3/Cloudinary/Local)

---

## 📊 Considerações de Escalabilidade

### Para Alta Concorrência de Usuários

1. **Autenticação Stateless (JWT)**
   - Não depende de sessões no servidor
   - Fácil escalar horizontalmente

2. **Cache Strategy**
   - Redis para cache de consultas frequentes
   - Cache de listas de cidades, bairros
   - Cache de resultados de busca (TTL curto)

3. **Banco de Dados**
   - Índices em colunas de busca frequente
   - Particionamento futuro (se necessário)
   - Read replicas (futuro)

4. **Upload de Imagens**
   - CDN para servir imagens
   - Thumbnails gerados automaticamente
   - Compressão de imagens

5. **API Rate Limiting**
   - Limite de requisições por IP/usuário
   - Proteção contra abuso

---

## 📝 Próximos Passos

1. **Revisar este README** e validar requisitos
2. **Decidir stack tecnológica** (recomendação: Node.js + React)
3. **Criar repositório Git** e estruturar projeto
4. **Configurar ambiente de desenvolvimento**
5. **Iniciar Fase 1** do desenvolvimento

---

## 📞 Contato e Suporte

Para dúvidas sobre o projeto, consulte este README ou a documentação técnica específica em `/docs`.

---

**Última atualização:** 2024
**Versão do Documento:** 1.0

