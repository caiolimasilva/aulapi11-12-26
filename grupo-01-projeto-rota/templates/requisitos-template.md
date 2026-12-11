# Documento de Requisitos — Projeto Rota

> **Squad:** Deivison, Kayo, Kauan, Pedro Henrique, Pedro Eduardo, Denyer  
> **Data:** 11/12/2026

## 1. Visão Geral e Problema
*Descreva em 1 parágrafo qual problema o Projeto Rota resolve para o passageiro de ônibus e qual é o objetivo do sistema.*

## 2. Público-Alvo
- **Principal:** Passageiros de transporte público que precisam de alerta ao se aproximar do ponto de descida.
- **Secundário:** *(Preencher se houver, ex.: administradores de linhas/rotas).*

## 3. Requisitos Funcionais (RF)
| Código | Requisito | Prioridade |
| :--- | :--- | :---: |
| **RF01** | O sistema deve permitir cadastrar e autenticar usuários (passageiros). | Alta |
| **RF02** | O sistema deve permitir buscar e selecionar uma linha de ônibus e a parada de destino. | Alta |
| **RF03** | O sistema deve capturar a localização atual (GPS) do usuário durante o trajeto. | Alta |
| **RF04** | O sistema deve permitir configurar o raio de distância para o alarme (ex.: 300m, 500m). | Alta |
| **RF05** | O sistema deve disparar um alarme sonoro/visual quando o usuário entrar no raio da parada. | Alta |
| **RF06** | O sistema deve permitir ativar, pausar ou cancelar um alarme em andamento. | Média |
| **RF07** | *(Adicionar outro RF do grupo, se houver)* | |

## 4. Requisitos Não Funcionais (RNF)
| Código | Categoria | Descrição |
| :--- | :--- | :--- |
| **RNF01** | Segurança / LGPD | Solicitar consentimento explícito para acesso ao GPS e armazenar senhas com hash. |
| **RNF02** | Usabilidade | Interface responsiva e legível para uso rápido em telas pequenas. |
| **RNF03** | Desempenho | Atualização de distância e disparo do alerta sem travar a navegação. |
| **RNF04** | Segurança (UC12) | Credenciais de banco e APIs devem ficar em variáveis de ambiente (`.env`). |

## 5. Regras de Negócio (RN)
- **RN01:** O raio mínimo configurável para o alarme é de `___` metros.
- **RN02:** Caso o usuário cancele o alarme manualmente, o monitoramento de localização deve ser encerrado.
- **RN03:** *(Adicionar regra de negócio específica do grupo).*
