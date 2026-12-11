# Checklist Guia — Grupo 2 (Cuida) · 11/12/2026

> Use este checklist para guiar a execução do squad durante as 3h de aula. Todos os itens abaixo usam conteúdos já vistos no curso até hoje (Front/Back, MySQL, Testes, Code Review, Refatoração, `.env`, OWASP e Git/Kanban).

## 1. Organização Inicial (15 min)
- [ ] Abrir o repositório oficial: https://github.com/StartupCuida
- [ ] Abrir o Trello: https://trello.com/b/QXPZ6G34/scrum-roseira-hestyx
- [ ] Criar uma branch de trabalho (ex.: `refactor/revisao-landing-integracao`)

## 2. Code Review & Refatoração da Landing Page Inicial
- [ ] Remover código comentado/morto e arquivos não usados
- [ ] Padronizar nomes de classes CSS, IDs e variáveis JS
- [ ] Validar responsividade (celular `360px` e desktop `1280px`)
- [ ] Preencher o relatório `templates/code-review-landing-template.md` e salvar em `docs/code-review-landing.md`

## 3. Destravando a Integração JS ↔ Python ↔ MySQL
- [ ] Preencher `templates/contrato-api-template.md` (salvar em `docs/contrato-api.md`) com **3 rotas reais**
- [ ] Testar o `fetch()` no Front-End JS chamando a API Python e recebendo JSON do MySQL
- [ ] Conferir CORS e códigos HTTP corretos (`200`, `201`, `400`, `404`, `500`)

## 4. Segurança, Logs & Teste de Regressão (UC11 + UC12)
- [ ] Tirar senha/usuário do MySQL do código Python e mover para `.env` (usar `templates/.env.example`)
- [ ] Garantir `.env` no `.gitignore`
- [ ] Garantir que erros do Python não exibem `traceback`/stack trace na resposta ao Front-End
- [ ] Preencher `templates/checklist-regressao-template.md` (salvar em `docs/teste-regressao.md`) validando a Landing Page após as mudanças

## 5. Pull Request, Entrega & Kanban
- [ ] Abrir Pull Request com commits semânticos (`refactor:`, `fix:`, `docs:`)
- [ ] **Entrega Obrigatória para Pontuação:** Garantir que **tudo** esteja commitado e enviado (`git push` / merge) no repositório declarado no Forms (https://github.com/StartupCuida) até o fim da aula para verificação e pontuação do docente
- [ ] Atualizar cards concluídos no Trello (https://trello.com/b/QXPZ6G34/scrum-roseira-hestyx)
