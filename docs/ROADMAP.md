# Roadmap de Desenvolvimento - "O que fazer"

## 📅 Timeline Estimada: 20 Semanas (5 Meses)

---

## 🎯 Fase 1: Setup e Infraestrutura (Semanas 1-2)

### Objetivos
- Configurar ambiente de desenvolvimento
- Estruturar projeto
- Configurar banco de dados
- Setup básico de autenticação

### Tarefas

#### Semana 1
- [ ] Criar repositório Git
- [ ] Configurar estrutura de pastas (frontend/backend)
- [ ] Setup do ambiente Node.js (ou PHP)
- [ ] Instalar dependências básicas
- [ ] Configurar variáveis de ambiente (.env)
- [ ] Criar banco de dados
- [ ] Executar migrations (criar tabelas)
- [ ] Popular tabela de cidades (lista completa do Brasil)
- [ ] Configurar conexão com banco de dados

#### Semana 2
- [ ] Setup do frontend (React ou HTML/CSS/JS)
- [ ] Configurar roteamento
- [ ] Setup de autenticação básica (JWT ou sessões)
- [ ] Configurar serviço de email (SendGrid/AWS SES)
- [ ] Configurar upload de imagens (local ou cloud)
- [ ] Criar middleware de autenticação
- [ ] Criar middleware de validação
- [ ] Configurar CORS
- [ ] Setup de logging/erros

### Entregáveis
- ✅ Ambiente de desenvolvimento funcionando
- ✅ Banco de dados criado e populado
- ✅ Estrutura básica do projeto
- ✅ Autenticação básica funcionando

---

## 👥 Fase 2: Autenticação e Perfis (Semanas 3-4)

### Objetivos
- Sistema completo de autenticação
- Cadastro e login de usuários
- Perfis de usuário e empreendedor

### Tarefas

#### Semana 3
- [ ] Página de cadastro de usuário (frontend)
- [ ] API de cadastro de usuário (backend)
- [ ] Validação de formulário (frontend e backend)
- [ ] Hash de senhas (bcrypt/argon2)
- [ ] Geração de token de verificação de email
- [ ] Envio de email de verificação
- [ ] Página de verificação de email
- [ ] API de verificação de email
- [ ] Página de login (frontend)
- [ ] API de login (backend)
- [ ] Geração de JWT token
- [ ] Armazenamento de token no frontend

#### Semana 4
- [ ] Página de cadastro de empreendedor
- [ ] API de cadastro de empreendedor
- [ ] Página de recuperação de senha (frontend)
- [ ] API de solicitação de recuperação de senha
- [ ] Envio de email de recuperação
- [ ] Página de redefinição de senha
- [ ] API de redefinição de senha
- [ ] Página de perfil (visualização)
- [ ] API de obtenção de perfil
- [ ] Página de edição de perfil
- [ ] API de atualização de perfil
- [ ] Upload de foto de perfil
- [ ] Validação de permissões (usuário vs empreendedor)

### Entregáveis
- ✅ Sistema de cadastro funcionando
- ✅ Sistema de login funcionando
- ✅ Verificação de email funcionando
- ✅ Recuperação de senha funcionando
- ✅ Perfis editáveis

---

## 🏢 Fase 3: Cadastro de Locais (Semanas 5-6)

### Objetivos
- Sistema completo de cadastro e gerenciamento de locais
- Integração com Google Maps
- Upload de fotos

### Tarefas

#### Semana 5
- [ ] Formulário de cadastro de local (frontend)
- [ ] Integração com Google Maps API (geocoding)
- [ ] Autocomplete de endereço
- [ ] Autocomplete de cidades (com estados)
- [ ] Componente de horários de funcionamento
- [ ] Checkbox de tipos de local (múltipla seleção)
- [ ] Upload de foto de destaque
- [ ] Upload de fotos auxiliares (4 fotos)
- [ ] Validação de formulário (frontend)
- [ ] API de criação de local (backend)
- [ ] Validação de dados (backend)
- [ ] Salvamento de horários de funcionamento
- [ ] Salvamento de tipos de local

#### Semana 6
- [ ] Lista de locais do empreendedor (frontend)
- [ ] API de listagem de locais do empreendedor
- [ ] Página de edição de local
- [ ] API de atualização de local
- [ ] Funcionalidade de desativar local
- [ ] API de desativação (soft delete)
- [ ] Otimização de imagens (thumbnails)
- [ ] Validação de permissões (apenas dono pode editar)

### Entregáveis
- ✅ Cadastro de locais funcionando
- ✅ Edição de locais funcionando
- ✅ Integração com Google Maps
- ✅ Upload de fotos funcionando

---

## 🎉 Fase 4: Cadastro de Eventos (Semanas 7-8)

### Objetivos
- Sistema completo de cadastro e gerenciamento de eventos
- Suporte a eventos únicos e recorrentes

### Tarefas

#### Semana 7
- [ ] Formulário de cadastro de evento (frontend)
- [ ] Autocomplete de locais (busca de locais cadastrados)
- [ ] Preenchimento automático de endereço ao selecionar local
- [ ] Componente de data única vs recorrente
- [ ] Seleção de dias da semana (para recorrentes)
- [ ] Seleção de horários (início e fim)
- [ ] Checkbox de tipos de evento (múltipla seleção)
- [ ] Upload de foto de destaque
- [ ] Validação de formulário (frontend)
- [ ] API de criação de evento (backend)
- [ ] Validação de dados (backend)
- [ ] Salvamento de dias recorrentes
- [ ] Salvamento de tipos de evento

#### Semana 8
- [ ] Lista de eventos do empreendedor (frontend)
- [ ] API de listagem de eventos do empreendedor
- [ ] Página de edição de evento
- [ ] API de atualização de evento
- [ ] Funcionalidade de desativar evento
- [ ] API de desativação (soft delete)
- [ ] Validação de permissões (apenas dono pode editar)

### Entregáveis
- ✅ Cadastro de eventos funcionando
- ✅ Edição de eventos funcionando
- ✅ Suporte a eventos únicos e recorrentes

---

## 🔍 Fase 5: Sistema de Busca (Semanas 9-10)

### Objetivos
- Páginas de busca de locais e eventos
- Filtros avançados
- Performance otimizada

### Tarefas

#### Semana 9
- [ ] Página de busca de locais (frontend)
- [ ] Dropdown de cidades (com busca)
- [ ] Dropdown de bairros (filtrado por cidade)
- [ ] Checkbox de tipos de local
- [ ] Campo de busca textual (nome)
- [ ] Botão "Aplicar filtros"
- [ ] API de busca de locais (backend)
- [ ] Query otimizada com índices
- [ ] Paginação de resultados
- [ ] Componente de card de local (resultado)
- [ ] Exibição de resultados (grid/lista)

#### Semana 10
- [ ] Página de busca de eventos (frontend)
- [ ] Filtros similares (cidade, bairro, tipo, nome)
- [ ] Filtro adicional: data do evento
- [ ] API de busca de eventos (backend)
- [ ] Query otimizada
- [ ] Paginação de resultados
- [ ] Componente de card de evento
- [ ] Botão "Abrir no Google Maps" nos cards
- [ ] Implementar cache de resultados (Redis)
- [ ] Otimização de performance

### Entregáveis
- ✅ Busca de locais funcionando
- ✅ Busca de eventos funcionando
- ✅ Filtros funcionando
- ✅ Performance otimizada

---

## 🌐 Fase 6: Páginas Públicas (Semanas 11-12)

### Objetivos
- Páginas públicas de visualização de locais e eventos
- Layout elegante e responsivo
- Integração com Google Maps

### Tarefas

#### Semana 11
- [ ] Página pública de local (frontend)
- [ ] Galeria de fotos (destaque + auxiliares)
- [ ] Exibição de todas as informações do local
- [ ] Horários de funcionamento formatados
- [ ] Tipos de local exibidos
- [ ] Redes sociais (links clicáveis)
- [ ] Informações de contato
- [ ] Descrição formatada
- [ ] Integração Google Maps (embed)
- [ ] Layout responsivo e elegante
- [ ] API de detalhes do local (backend)

#### Semana 12
- [ ] Página pública de evento (frontend)
- [ ] Exibição de todas as informações do evento
- [ ] Data/horário formatados
- [ ] Link para local (se houver)
- [ ] Tipos de evento exibidos
- [ ] Link de ingressos
- [ ] Redes sociais
- [ ] Integração Google Maps (se tiver endereço)
- [ ] Layout responsivo e elegante
- [ ] API de detalhes do evento (backend)
- [ ] Botão de compartilhamento (Web Share API)

### Entregáveis
- ✅ Páginas públicas de locais funcionando
- ✅ Páginas públicas de eventos funcionando
- ✅ Layout responsivo e elegante

---

## ❤️ Fase 7: Sistema de Favoritos (Semana 13)

### Objetivos
- Usuários podem favoritar locais e eventos
- Lista de favoritos no perfil

### Tarefas

- [ ] API de favoritar local (backend)
- [ ] API de favoritar evento (backend)
- [ ] API de desfavoritar (backend)
- [ ] API de listar favoritos (backend)
- [ ] Botão de favorito nas páginas públicas (frontend)
- [ ] Indicador visual de favoritado
- [ ] Lista de favoritos no perfil do usuário
- [ ] Separação de favoritos (locais e eventos)
- [ ] Validação (apenas usuários podem favoritar)

### Entregáveis
- ✅ Sistema de favoritos funcionando
- ✅ Favoritos exibidos no perfil

---

## ⭐ Fase 8: Sistema de Avaliações (Semanas 14-15)

### Objetivos
- Sistema completo de avaliações (NPS e CSAT)
- Exibição de médias e comentários

### Tarefas

#### Semana 14
- [ ] Componente de avaliação de local (frontend)
- [ ] Componente NPS (0-10) com ícones clicáveis
- [ ] Componente CSAT (estrelas 1-5)
- [ ] Opção N/A para campos opcionais
- [ ] Campo de observações (máx 500 caracteres)
- [ ] Validação de formulário
- [ ] API de criação de avaliação de local (backend)
- [ ] Validação (1 avaliação por usuário por local)
- [ ] Cálculo de médias (backend)
- [ ] API de listagem de avaliações de local

#### Semana 15
- [ ] Componente de avaliação de evento (frontend)
- [ ] API de criação de avaliação de evento (backend)
- [ ] Validação (1 avaliação por usuário por evento)
- [ ] Cálculo de médias (backend)
- [ ] API de listagem de avaliações de evento
- [ ] Exibição de médias nas páginas públicas
- [ ] Lista de comentários nas páginas públicas
- [ ] Formatação de avaliações (nome do usuário, data, etc)
- [ ] Validação (apenas usuários podem avaliar)

### Entregáveis
- ✅ Sistema de avaliações de locais funcionando
- ✅ Sistema de avaliações de eventos funcionando
- ✅ Médias e comentários exibidos

---

## 🏠 Fase 9: Página Inicial e Navegação (Semana 16)

### Objetivos
- Página inicial atrativa e funcional
- Navegação intuitiva

### Tarefas

- [ ] Design da página inicial
- [ ] Header com logo e menu
- [ ] Menu responsivo (mobile)
- [ ] Hero section com título e descrição
- [ ] Cards de navegação (Locais e Eventos)
- [ ] Portal de notícias (estrutura básica)
- [ ] Área para banners
- [ ] Lógica de exibição de menu (login/perfil/logout)
- [ ] Footer
- [ ] Navegação entre páginas
- [ ] Testes de responsividade

### Entregáveis
- ✅ Página inicial funcionando
- ✅ Navegação completa
- ✅ Layout responsivo

---

## ✨ Fase 10: Refinamentos e Otimizações (Semanas 17-18)

### Objetivos
- Melhorar performance
- Corrigir bugs
- Otimizar experiência do usuário

### Tarefas

#### Semana 17
- [ ] Testes de responsividade (múltiplos dispositivos)
- [ ] Otimização de imagens (compressão, lazy loading)
- [ ] Lazy loading de componentes
- [ ] Implementar cache agressivo (Redis)
- [ ] Otimizar queries do banco de dados
- [ ] Adicionar índices faltantes
- [ ] Testes de performance
- [ ] Correção de bugs encontrados

#### Semana 18
- [ ] SEO básico (meta tags, structured data)
- [ ] Tratamento de erros (páginas de erro)
- [ ] Validações de segurança
- [ ] Testes de carga (simular muitos usuários)
- [ ] Melhorias de UX baseadas em feedback
- [ ] Ajustes de design
- [ ] Documentação do código
- [ ] Testes finais

### Entregáveis
- ✅ Sistema otimizado
- ✅ Bugs corrigidos
- ✅ Performance melhorada

---

## 🚀 Fase 11: Deploy e Produção (Semanas 19-20)

### Objetivos
- Sistema em produção
- Monitoramento configurado
- Backup automático

### Tarefas

#### Semana 19
- [ ] Configurar ambiente de produção
- [ ] Configurar variáveis de ambiente de produção
- [ ] Deploy do backend
- [ ] Deploy do frontend
- [ ] Configurar domínio
- [ ] Configurar SSL/HTTPS
- [ ] Configurar CDN (se necessário)
- [ ] Testes em produção

#### Semana 20
- [ ] Configurar backup automático do banco
- [ ] Configurar monitoramento (logs, erros)
- [ ] Configurar alertas
- [ ] Documentação final
- [ ] Guia de deploy
- [ ] Treinamento (se necessário)
- [ ] Lançamento oficial

### Entregáveis
- ✅ Sistema em produção
- ✅ Monitoramento configurado
- ✅ Backup automático

---

## 📊 Métricas de Sucesso

### Performance
- [ ] Tempo de carregamento inicial < 3 segundos
- [ ] Tempo de resposta da API < 500ms (p95)
- [ ] Suportar pelo menos 100 usuários simultâneos

### Funcionalidades
- [ ] Todos os cadastros funcionando
- [ ] Busca retornando resultados corretos
- [ ] Avaliações sendo salvas
- [ ] Favoritos funcionando

### Qualidade
- [ ] Sem erros críticos em produção
- [ ] Responsivo em todos os dispositivos testados
- [ ] Acessibilidade básica implementada

---

## 🔄 Próximas Funcionalidades (Futuro)

### Fase 12: Melhorias e Expansão
- [ ] App mobile (React Native)
- [ ] Notificações push
- [ ] Sistema de recomendações (IA)
- [ ] Chat entre usuários
- [ ] Sistema de cupons/descontos
- [ ] Integração com redes sociais (login social)
- [ ] Dashboard de analytics para empreendedores
- [ ] Sistema de relatórios
- [ ] Moderação de conteúdo
- [ ] Sistema de denúncias

---

## 📝 Notas Importantes

### Prioridades
1. **Crítico:** Autenticação, cadastros, busca básica
2. **Importante:** Avaliações, favoritos, páginas públicas
3. **Desejável:** Otimizações, refinamentos

### Riscos e Mitigações
- **Risco:** Integração Google Maps pode ter custos
  - **Mitigação:** Usar API com limites, monitorar uso
- **Risco:** Upload de muitas imagens pode encher servidor
  - **Mitigação:** Usar cloud storage, compressão de imagens
- **Risco:** Muitos usuários simultâneos
  - **Mitigação:** Usar JWT, Redis, otimizar queries

### Dependências Externas
- Google Maps API (geocoding, embed)
- Serviço de email (SendGrid/AWS SES)
- Serviço de storage (AWS S3/Cloudinary - opcional)

---

**Última atualização:** 2024

