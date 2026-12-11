# Contrato de Integração Front (JS) ↔ Back (Python) ↔ MySQL — Cuida

> **Objetivo:** Documentar exatamente o que o JavaScript envia (`fetch`) e o que o Python + MySQL devolvem em JSON, evitando erros de integração.
> **URL Base Local:** `http://localhost:5000` *(ou porta usada pelo Python)*

---

## Rota 1 — Exemplo: Listar Avisos do Condomínio
- **Método & URL:** `GET /api/avisos`
- **Headers:** `Content-Type: application/json`
- **Resposta Sucesso (`200 OK`):**
```json
[
  {
    "id": 1,
    "titulo": "Manutenção da caixa d'água",
    "data": "2026-12-12"
  }
]
```
- **Resposta Erro (`500`):** `{ "erro": "Erro interno ao buscar avisos", "correlation_id": "req-123" }`

---

## Rota 2 — Exemplo: Cadastrar Solicitação / Contato
- **Método & URL:** `POST /api/solicitacoes`
- **Body enviado pelo JS (`JSON.stringify`):**
```json
{
  "nome": "Morador Teste",
  "apartamento": "204B",
  "mensagem": "Lâmpada queimada no corredor"
}
```
- **Resposta Sucesso (`201 Created`):** `{ "id": 10, "mensagem": "Solicitação registrada!" }`
- **Resposta Erro de Validação (`400 Bad Request`):** `{ "erro": "Campos obrigatórios ausentes" }`

---

## Rota 3 — *(Preencher com outra rota real do sistema Cuida)*
- **Método & URL:**
- **Body enviado pelo JS:**
- **Resposta Sucesso:**
- **Resposta Erro:**
