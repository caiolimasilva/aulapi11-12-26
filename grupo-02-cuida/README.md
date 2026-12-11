# Grupo 2 — Cuida (Aula 11/12/2026 · 3h)

> **Projeto:** Plataforma para centralizar comunicação e serviços condominiais (moradores, síndicos e administradores)  
> **Integrantes:** Kayk, Tarso, Rosa, Thiago, Jefferson, Guilherme  
> **Stack:** HTML5, CSS3, JavaScript · Python · MySQL · VS Code · Figma  
> **Repositório oficial:** https://github.com/StartupCuida  
> **Quadro Kanban:** https://trello.com/b/QXPZ6G34/scrum-roseira-hestyx  
> **Estágio atual:** MVP funcional pronto para testes e refinamentos  
> **Foco de apoio do docente:** Ajudar na lógica por trás da integração entre linguagens (JS ↔ Python ↔ MySQL).  
> **Guia passo a passo:** [`CHECKLIST.md`](./CHECKLIST.md) | **Templates prontos:** [`templates/`](./templates/)

---

## O que vocês propuseram para 11/12
- Revisão de Códigos da Landing Page Inicial

---

## Instruções Passo a Passo (Para Executar em 3h)

### 1. Revisão e Refatoração da Landing Page Inicial (UC12)
**Responsáveis:** Kayk, Jeff e Rosa
1. Façam um **Code Review** completo no HTML, CSS e JS da Landing Page:
   - Removam código comentado/morto e arquivos não utilizados.
   - Padronizem nomes de classes, IDs e variáveis (sem nomes genéricos como `x`, `teste1`).
   - Testem responsividade (celular `360px` vs desktop `1280px`) no DevTools.
   - Apliquem validação amigável nos formulários (ex.: contato/cadastro) antes de enviar.
2. Subam as alterações em **branch + Pull Request** usando commits semânticos (`refactor:`, `fix:`, `style:`).

### 2. Destravando a Integração JS ↔ Python ↔ MySQL (`docs/contrato-api.md`)
**Responsáveis:** Thiago, Tarso, Guilherme (Back/DB) + Rosa (Front/DB)
1. Documentem em `docs/contrato-api.md` **pelo menos 3 endpoints reais** que conectam o Front JS ao Back Python (ex.: `POST /api/chamados`, `GET /api/avisos`, `POST /api/login`):
   - Método HTTP + URL
   - JSON enviado pelo Front (`fetch`)
   - JSON devolvido pelo Python + status HTTP (`200`, `201`, `400`, `404`, `500`)
2. Testem a ponta a ponta no VS Code: Front-End fazendo `fetch()` → Python recebendo JSON → consulta parametrizada no MySQL → resposta limpa no Front (configurando CORS corretamente, sem deixar erro de CORS travar a requisição).

### 3. Segurança, Logs & Teste de Regressão (UC12)
**Responsáveis:** Thiago, Tarso e Guilherme
1. **Secrets:** Verifiquem se senha/usuário do MySQL **não estão hardcoded** no código Python. Movam para `.env`, adicionem `.env` no `.gitignore` e criem `.env.example`.
2. **OWASP A10 (Erros):** Garantam que exceções do Python/MySQL sejam logadas no servidor (com data/hora e contexto), mas devolvam apenas mensagem amigável ao Front-End (sem `traceback` exposto na tela).
3. **Regressão:** Executem um checklist manual (ou script) confirmando que a Landing Page revisada não quebrou nenhum link, formulário ou rota existente.

### 4. Atualização do Kanban
**Responsáveis:** Todos
- Atualizem os cards concluídos no Trello e no GitHub Projects, preparando a entrega de **18/12** (*Revisão de Códigos da Página de Vendas de Apartamentos*).

---

## Checklist de Entregáveis até o Fim da Aula
- [ ] Landing Page revisada, limpa e responsiva (via PR / commits semânticos)
- [ ] `docs/contrato-api.md` documentado com pelo menos 3 rotas JS ↔ Python ↔ MySQL testadas
- [ ] Credenciais do MySQL protegidas com `.env` + `.env.example` + `.gitignore`
- [ ] Tratamento de erro sem vazar stack trace no Python
- [ ] Quadro Trello / GitHub atualizado
