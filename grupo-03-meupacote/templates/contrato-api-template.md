# Contrato da API REST — MeuPacote

> **Base URL Local:** `http://localhost:3000`  
> **Formato:** `application/json`

## 1. Saúde da API (Observabilidade UC12)
- **`GET /health`** → Retorna `200 OK`: `{ "status": "ok", "servico": "meupacote-api" }`

## 2. Autenticação
- **`POST /auth/cadastro`** → Body: `{ "nome", "email", "senha" }` → `201 Created`
- **`POST /auth/login`** → Body: `{ "email", "senha" }` → `200 OK`: `{ "token": "..." }`

## 3. Encomendas (Requer Header `Authorization: Bearer <token>`)
- **`GET /encomendas`** → Lista apenas as encomendas do usuário autenticado (OWASP A01).
- **`POST /encomendas`** → Body: `{ "loja": "Shopee", "nome_produto": "Teclado", "codigo_rastreio": "BR123456" }` → `201 Created`
- **`PATCH /encomendas/:id`** → Atualiza status ou previsão (validando se a encomenda pertence ao usuário logado; senão retorna `403 Forbidden`).
- **`DELETE /encomendas/:id`** → Remove encomenda do usuário autenticado (`200 OK` ou `204 No Content`).
