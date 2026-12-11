# Checklist Guia — Grupo 3 (MeuPacote) · 11/12/2026

> Use este checklist para guiar a execução do squad durante as 3h de aula. Todos os itens abaixo usam **apenas conteúdos já vistos até hoje** (Requisitos, Banco PostgreSQL, API REST Node/Express, `.env`, `/health` e Git/Kanban).

## 1. Organização Inicial (15 min)
- [ ] Abrir o repositório oficial: https://github.com/Lucas-silvasoares/MeuPacote
- [ ] Abrir o Trello: https://trello.com/b/JyFCjJ40
- [ ] Copiar os templates da pasta `templates/` para a pasta `docs/` do repositório oficial

## 2. Documento de Visão e Requisitos (`docs/visao-e-escopo.md`)
- [ ] Preencher `templates/visao-e-escopo-template.md` com problema, solução, público-alvo e objetivos
- [ ] Definir os **Requisitos Funcionais (`RF01` a `RF07`)** do sistema de encomendas
- [ ] Definir os **Requisitos Não Funcionais (`RNF`)** (segurança de senha/JWT, LGPD, `.env`)
- [ ] Registrar o cronograma das etapas de desenvolvimento

## 3. Modelagem PostgreSQL (`docs/schema.sql`)
- [ ] Completar `templates/schema-postgres-template.sql` com as tabelas `usuarios`, `encomendas` e `movimentacoes`
- [ ] Conferir `PRIMARY KEY`, `FOREIGN KEY` e restrições de status

## 4. Contrato da API REST & Esqueleto Express
- [ ] Preencher `templates/contrato-api-template.md` (salvar em `docs/contrato-api.md`) com as rotas de autenticação e encomendas
- [ ] Criar a coleção no **Postman** para testar os endpoints do Back-End
- [ ] Subir o esqueleto inicial do Express (`/backend`) com `GET /health` retornando `{ "status": "ok" }`
- [ ] Configurar `.gitignore` (ignorando `.env`, `node_modules/`) e `.env.example` (usando `templates/.env.example`)

## 5. Entrega no GitHub & Trello
- [ ] **Entrega Obrigatória para Pontuação:** Fazer commit e `git push` de **tudo** (documentação, `schema.sql`, `contrato-api.md` e esqueleto Express) para o repositório declarado no Forms (https://github.com/Lucas-silvasoares/MeuPacote) até o fim da aula para verificação e pontuação do docente
- [ ] Atualizar os cards no Trello (https://trello.com/b/JyFCjJ40)
