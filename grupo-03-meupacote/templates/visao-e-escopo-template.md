# Documento de Visão e Escopo — MeuPacote

> **Squad:** Lucas Silva, Abraão Gomes, Moisés Adalberto, Jadson Ruan  
> **Data:** 11/12/2026

## 1. Problema e Solução
- **Problema:** Pessoas que compram em diferentes lojas (Amazon, Shopee, Mercado Livre, AliExpress, SHEIN) precisam abrir vários aplicativos diferentes para acompanhar suas encomendas.
- **Solução:** O **MeuPacote** centraliza o cadastro e acompanhamento de encomendas em um único lugar, organizado por status e previsão de entrega.

## 2. Público-Alvo e Objetivos
- **Público-alvo:** Compradores frequentes de e-commerce que desejam praticidade e controle das entregas.
- **Objetivo do MVP:** Permitir cadastro de usuário, registro manual de encomendas, listagem por status, visualização de movimentações e edição/exclusão de pedidos.

## 3. Requisitos Funcionais (RF)
| Código | Requisito | Prioridade |
| :--- | :--- | :---: |
| **RF01** | O sistema deve permitir cadastrar e autenticar usuários. | Alta |
| **RF02** | O usuário deve poder cadastrar uma encomenda (loja, produto, código de rastreio e previsão). | Alta |
| **RF03** | O sistema deve listar as encomendas do usuário separadas por status (`postado`, `em_transito`, `saiu_para_entrega`, `entregue`). | Alta |
| **RF04** | O usuário deve poder visualizar detalhes e histórico de movimentações da encomenda. | Alta |
| **RF05** | O usuário deve poder editar ou excluir uma encomenda cadastrada. | Média |
| **RF06** | O sistema deve permitir buscar encomendas por nome do produto ou loja. | Média |
| **RF07** | *(Adicionar outro RF, ex.: notificações de mudança de status)* | |

## 4. Requisitos Não Funcionais (RNF)
- **RNF01 (Segurança / OWASP A01):** Cada usuário só pode visualizar, editar e excluir suas próprias encomendas (validação de `usuario_id`).
- **RNF02 (Credenciais / UC12):** Senhas armazenadas com hash; `DATABASE_URL` e `JWT_SECRET` em `.env`.
- **RNF03 (LGPD):** Coletar apenas dados essenciais do usuário e não expor stack trace em erros HTTP 500.

## 5. Etapas do Projeto
1. **Etapa 1 (11/12):** Planejamento, documentação, modelagem PostgreSQL e contrato da API.
2. **Etapa 2 (18/12):** Identidade visual, protótipo de telas e API REST funcional.
3. **Etapa 3 (Janeiro–Fevereiro):** Implementação da interface, integrações, testes e entrega final.
