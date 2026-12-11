# Grupo 3 — MeuPacote (Aula 11/12/2026 · 3h)

> **Projeto:** Aplicativo para centralizar e acompanhar encomendas de múltiplas lojas (Amazon, Shopee, Mercado Livre, AliExpress, SHEIN)  
> **Integrantes:** Lucas Silva, Abraão Gomes, Moisés Adalberto, Jadson Ruan  
> **Stack:** React Native + Expo · Node.js + Express · PostgreSQL · VS Code · Postman  
> **Repositório oficial:** https://github.com/Lucas-silvasoares/MeuPacote  
> **Quadro Kanban:** https://trello.com/b/JyFCjJ40  
> **Estágio atual:** Ideação / Levantamento de requisitos  
> **Foco de apoio do docente:** Estruturar a documentação, banco PostgreSQL e contrato da API REST usando os conteúdos já vistos até hoje.  
> **Guia passo a passo:** [`CHECKLIST.md`](./CHECKLIST.md) | **Templates prontos:** [`templates/`](./templates/)

---

## O que vocês propuseram para 11/12
- Planejamento e documentação (visão, escopo, problema, público-alvo, objetivos, RF/RNF, funcionalidades e etapas)

---

## Instruções Passo a Passo (Para Executar em 3h)

### 1. Documento de Visão e Requisitos (`docs/visao-e-escopo.md`)
**Responsáveis:** Lucas e Moisés
1. Escrevam o documento estruturado contendo:
   - **Problema & Solução:** Dor de acompanhar compras em apps separados vs. centralização no MeuPacote.
   - **Público-alvo & Objetivos** (com foco no MVP realizável até 19/02).
   - **Requisitos Funcionais (`RF01` a `RF08`):** Cadastro/login, cadastrar encomenda manualmente (loja, produto, código de rastreio), listar encomendas com filtro/status, editar/excluir pedido, visualizar histórico de movimentações.
   - **Requisitos Não Funcionais (`RNF`):** Segurança (hash de senha + JWT, sem expor secrets), LGPD, responsividade mobile (Expo).
   - **Cronograma de Etapas** alinhado às entregas quinzenais/semanais.

### 2. Modelagem PostgreSQL (`docs/schema.sql`)
**Responsável:** Abraão
1. Criem o script SQL para PostgreSQL contendo pelo menos 3 tabelas:
   - `usuarios` (`id`, `nome`, `email`, `senha_hash`, `criado_em`)
   - `encomendas` (`id`, `usuario_id`, `loja`, `nome_produto`, `codigo_rastreio`, `status`, `previsao_entrega`, `criado_em`)
   - `movimentacoes` (`id`, `encomenda_id`, `descricao`, `local`, `data_evento`)
2. Garantam `PRIMARY KEY`, `FOREIGN KEY` (`ON DELETE CASCADE` quando aplicável) e `CHECK` ou `ENUM` para os status (`postado`, `em_transito`, `saiu_para_entrega`, `entregue`).

### 3. Contrato da API REST + Esqueleto Express (`docs/contrato-api.md` + `/backend`)
**Responsáveis:** Lucas e Jadson
1. Definam em `docs/contrato-api.md` (e em uma coleção no **Postman**) as rotas que o app **React Native + Expo** vai consumir:
   - `GET /health` (saúde da API — padrão UC12)
   - `POST /auth/cadastro` e `POST /auth/login`
   - `GET /encomendas` e `POST /encomendas`
   - `PATCH /encomendas/:id` e `DELETE /encomendas/:id`
2. Subam a estrutura inicial do Express no repositório com `.gitignore`, `.env.example` (`PORT`, `DATABASE_URL`, `JWT_SECRET`) e `GET /health` respondendo `{ status: "ok" }`.

### 4. Organização GitHub + Trello
**Responsáveis:** Todos
- Subam os documentos e o esqueleto para o GitHub oficial e distribuam os cards no Trello para a próxima semana (quando o Moisés e o squad vão aprender React Native + Expo na prática).

---

## Checklist de Entregáveis até o Fim da Aula
- [ ] `docs/visao-e-escopo.md` completo no GitHub oficial
- [ ] `docs/schema.sql` pronto para PostgreSQL (com PKs e FKs)
- [ ] `docs/contrato-api.md` (+ coleção Postman exportada em `docs/`)
- [ ] Esqueleto Express com `/health`, `.gitignore` e `.env.example`
- [ ] Quadro Trello atualizado
