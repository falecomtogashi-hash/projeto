# Documentação da API - "O que fazer"

## Base URL
```
http://localhost:3000/api (desenvolvimento)
https://api.oquefazer.com.br/api (produção)
```

## Autenticação
A maioria das rotas requer autenticação via JWT token no header:
```
Authorization: Bearer <token>
```

---

## 🔐 Autenticação

### POST /auth/register
Registrar novo usuário ou empreendedor

**Body:**
```json
{
  "name": "João Silva",
  "email": "joao@example.com",
  "phone": "(11) 99999-9999",
  "birthDate": "1990-01-15",
  "password": "senhaSegura123",
  "userType": "user" // ou "entrepreneur"
}
```

**Response (201):**
```json
{
  "message": "Usuário criado com sucesso. Verifique seu email.",
  "userId": 1
}
```

### POST /auth/login
Fazer login

**Body:**
```json
{
  "email": "joao@example.com",
  "password": "senhaSegura123"
}
```

**Response (200):**
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "name": "João Silva",
    "email": "joao@example.com",
    "userType": "user"
  }
}
```

### POST /auth/verify-email
Verificar email com token

**Body:**
```json
{
  "token": "verification_token_here"
}
```

### POST /auth/forgot-password
Solicitar recuperação de senha

**Body:**
```json
{
  "email": "joao@example.com"
}
```

### POST /auth/reset-password
Redefinir senha com token

**Body:**
```json
{
  "token": "reset_token_here",
  "newPassword": "novaSenha123"
}
```

---

## 👤 Usuários

### GET /users/profile
Obter perfil do usuário logado

**Headers:** `Authorization: Bearer <token>`

**Response (200):**
```json
{
  "id": 1,
  "name": "João Silva",
  "email": "joao@example.com",
  "phone": "(11) 99999-9999",
  "birthDate": "1990-01-15",
  "profilePhoto": "https://...",
  "userType": "user",
  "favorites": {
    "locals": [...],
    "events": [...]
  }
}
```

### PUT /users/profile
Atualizar perfil do usuário

**Headers:** `Authorization: Bearer <token>`

**Body:**
```json
{
  "name": "João Silva Santos",
  "phone": "(11) 88888-8888",
  "birthDate": "1990-01-15",
  "profilePhoto": "base64_ou_url"
}
```

### GET /users/favorites
Obter favoritos do usuário

**Headers:** `Authorization: Bearer <token>`

**Query Params:**
- `type`: `local` ou `event` (opcional)

**Response (200):**
```json
{
  "locals": [...],
  "events": [...]
}
```

---

## 🏢 Locais

### GET /locals
Listar locais (com filtros)

**Query Params:**
- `city`: Nome da cidade
- `neighborhood`: Nome do bairro
- `types`: Array de tipos (ex: `Bar,Restaurante`)
- `search`: Busca textual no nome
- `page`: Número da página (default: 1)
- `limit`: Itens por página (default: 20)

**Response (200):**
```json
{
  "data": [
    {
      "id": 1,
      "name": "Bar do João",
      "neighborhood": "Centro",
      "city": "São Paulo",
      "highlightPhoto": "https://...",
      "types": ["Bar", "Musica Ao Vivo"],
      "operatingHours": {...}
    }
  ],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 100,
    "totalPages": 5
  }
}
```

### GET /locals/:id
Obter detalhes de um local

**Response (200):**
```json
{
  "id": 1,
  "name": "Bar do João",
  "address": {
    "street": "Rua das Flores",
    "number": "123",
    "neighborhood": "Centro",
    "city": "São Paulo",
    "state": "SP",
    "latitude": -23.5505,
    "longitude": -46.6333
  },
  "phone": "(11) 99999-9999",
  "email": "contato@bardojoao.com",
  "website": "https://...",
  "instagram": "@bardojoao",
  "facebook": "https://...",
  "youtube": "https://...",
  "twitter": "@bardojoao",
  "highlightPhoto": "https://...",
  "photos": ["https://...", "https://..."],
  "types": ["Bar", "Musica Ao Vivo"],
  "operatingHours": {
    "monday": {"open": "18:00", "close": "02:00"},
    "tuesday": {"open": "18:00", "close": "02:00"},
    ...
  },
  "description": "Bar descontraído com música ao vivo...",
  "reviews": {
    "average": {
      "nps": 8.5,
      "service": 4.2,
      "environment": 4.5,
      ...
    },
    "total": 25
  },
  "isFavorite": false // se usuário está logado
}
```

### POST /locals
Criar novo local (apenas empreendedores)

**Headers:** `Authorization: Bearer <token>`

**Body:**
```json
{
  "name": "Bar do João",
  "street": "Rua das Flores",
  "number": "123",
  "neighborhood": "Centro",
  "city": "São Paulo",
  "state": "SP",
  "latitude": -23.5505,
  "longitude": -46.6333,
  "phone": "(11) 99999-9999",
  "email": "contato@bardojoao.com",
  "website": "https://...",
  "instagram": "@bardojoao",
  "operatingHours": {
    "monday": {"open": "18:00", "close": "02:00", "closed": false},
    "tuesday": {"open": "18:00", "close": "02:00", "closed": false},
    ...
  },
  "types": ["Bar", "Musica Ao Vivo"],
  "description": "Bar descontraído...",
  "highlightPhoto": "base64_ou_file",
  "photos": ["base64_ou_file", ...]
}
```

### PUT /locals/:id
Atualizar local (apenas o dono)

**Headers:** `Authorization: Bearer <token>`

**Body:** (mesmo formato do POST)

### DELETE /locals/:id
Desativar local (soft delete)

**Headers:** `Authorization: Bearer <token>`

### GET /locals/my-locals
Listar locais do empreendedor logado

**Headers:** `Authorization: Bearer <token>`

---

## 🎉 Eventos

### GET /events
Listar eventos (com filtros)

**Query Params:**
- `city`: Nome da cidade
- `neighborhood`: Nome do bairro
- `types`: Array de tipos
- `search`: Busca textual
- `date`: Filtrar por data (YYYY-MM-DD)
- `page`: Número da página
- `limit`: Itens por página

**Response (200):**
```json
{
  "data": [
    {
      "id": 1,
      "name": "Show de Rock",
      "eventDate": "2024-12-25",
      "startTime": "20:00",
      "endTime": "23:00",
      "neighborhood": "Centro",
      "city": "São Paulo",
      "highlightPhoto": "https://...",
      "types": ["Show", "Rock"]
    }
  ],
  "pagination": {...}
}
```

### GET /events/:id
Obter detalhes de um evento

**Response (200):**
```json
{
  "id": 1,
  "name": "Show de Rock",
  "local": {
    "id": 1,
    "name": "Bar do João"
  },
  "address": {...},
  "eventDate": "2024-12-25",
  "isRecurring": false,
  "recurringDays": null,
  "startTime": "20:00",
  "endTime": "23:00",
  "phone": "(11) 99999-9999",
  "email": "contato@evento.com",
  "ticketLink": "https://...",
  "website": "https://...",
  "instagram": "@evento",
  "highlightPhoto": "https://...",
  "types": ["Show", "Rock"],
  "description": "Show incrível...",
  "reviews": {...},
  "isFavorite": false
}
```

### POST /events
Criar novo evento (apenas empreendedores)

**Headers:** `Authorization: Bearer <token>`

**Body:**
```json
{
  "name": "Show de Rock",
  "localId": 1, // opcional
  "street": "Rua das Flores",
  "number": "123",
  "neighborhood": "Centro",
  "city": "São Paulo",
  "state": "SP",
  "eventDate": "2024-12-25", // ou null se for recorrente
  "isRecurring": false,
  "recurringDays": [5, 6], // se for recorrente (5=sexta, 6=sábado)
  "startTime": "20:00",
  "endTime": "23:00",
  "types": ["Show", "Rock"],
  "description": "Show incrível...",
  "highlightPhoto": "base64_ou_file"
}
```

### PUT /events/:id
Atualizar evento

### DELETE /events/:id
Desativar evento

### GET /events/my-events
Listar eventos do empreendedor logado

---

## ⭐ Avaliações

### POST /locals/:id/reviews
Criar avaliação de local

**Headers:** `Authorization: Bearer <token>`

**Body:**
```json
{
  "npsScore": 9,
  "serviceSatisfaction": 5,
  "environmentSatisfaction": 4,
  "soundSystemSatisfaction": 5,
  "lightingSatisfaction": 4,
  "foodSatisfaction": 5,
  "drinksSatisfaction": 5,
  "securitySatisfaction": 5,
  "cleanlinessSatisfaction": 5,
  "comments": "Local incrível! Recomendo."
}
```

### GET /locals/:id/reviews
Listar avaliações de um local

**Query Params:**
- `page`: Número da página
- `limit`: Itens por página

**Response (200):**
```json
{
  "average": {
    "nps": 8.5,
    "service": 4.2,
    "environment": 4.5,
    ...
  },
  "reviews": [
    {
      "id": 1,
      "user": {
        "name": "João Silva",
        "profilePhoto": "https://..."
      },
      "npsScore": 9,
      "serviceSatisfaction": 5,
      "comments": "Local incrível!",
      "createdAt": "2024-01-15T10:00:00Z"
    }
  ],
  "pagination": {...}
}
```

### POST /events/:id/reviews
Criar avaliação de evento

**Headers:** `Authorization: Bearer <token>`

**Body:**
```json
{
  "npsScore": 8,
  "organizationSatisfaction": 5,
  "cleanlinessSatisfaction": 4,
  "securitySatisfaction": 5,
  "comments": "Evento muito bem organizado!"
}
```

### GET /events/:id/reviews
Listar avaliações de um evento

---

## ❤️ Favoritos

### POST /favorites
Adicionar favorito

**Headers:** `Authorization: Bearer <token>`

**Body:**
```json
{
  "type": "local", // ou "event"
  "favoriteId": 1
}
```

### DELETE /favorites/:type/:id
Remover favorito

**Headers:** `Authorization: Bearer <token>`

---

## 🔍 Utilitários

### GET /cities
Listar cidades (autocomplete)

**Query Params:**
- `search`: Busca textual
- `state`: Filtrar por estado (opcional)

**Response (200):**
```json
[
  {
    "id": 1,
    "name": "São Paulo",
    "state": "SP",
    "stateName": "São Paulo"
  }
]
```

### GET /neighborhoods
Listar bairros de uma cidade

**Query Params:**
- `city`: Nome da cidade
- `state`: Sigla do estado

### POST /upload
Upload de imagem

**Headers:** `Authorization: Bearer <token>`

**Body:** `multipart/form-data` com campo `image`

**Response (200):**
```json
{
  "url": "https://...",
  "thumbnail": "https://..."
}
```

---

## 📊 Códigos de Status HTTP

- `200` - Sucesso
- `201` - Criado com sucesso
- `400` - Requisição inválida
- `401` - Não autenticado
- `403` - Não autorizado
- `404` - Não encontrado
- `422` - Erro de validação
- `500` - Erro interno do servidor

---

## 🔒 Segurança

- Todas as rotas protegidas requerem JWT válido
- Rate limiting: 100 requisições por minuto por IP
- Validação de inputs em todas as rotas
- Sanitização de dados
- CORS configurado para domínios permitidos

---

**Última atualização:** 2024

