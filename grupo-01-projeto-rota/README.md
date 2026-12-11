# Grupo 1 — Projeto Rota (Aula 11/12/2026 · 3h)

> **Projeto:** Alarme de proximidade de ônibus para passageiros  
> **Integrantes:** Deivison, Kayo, Kauan, Pedro Henrique, Pedro Eduardo, Denyer  
> **Stack:** ReactJS · Spring Boot · MySQL · VS Code · GitHub · Trello  
> **Repositório oficial:** https://github.com/deivisonfassis/projetorota  
> **Quadro Kanban:** https://trello.com/b/tO71CnOc/scrun-startup-oniby  
> **Estágio atual:** Ideação / Levantamento de requisitos  
> **Foco de apoio do docente:** Destravar a modelagem e estrutura base antes da implementação nas tecnologias.  
> **Guia passo a passo:** [`CHECKLIST.md`](./CHECKLIST.md) | **Templates prontos:** [`templates/`](./templates/)

---

## O que vocês propuseram para 11/12
- Documentação com requisitos e diagramas
- Modelagem de dados

---

## Instruções Passo a Passo (Para Executar em 3h)

### 1. Documentação de Requisitos (`docs/requisitos.md`)
**Responsável principal:** Deivison (com validação de todo o squad)
1. Descreva em 1 parágrafo o problema do passageiro que perde o ponto e a solução do **Projeto Rota**.
2. Liste os **Requisitos Funcionais (`RF01` a `RF08`)**, por exemplo:
   - `RF01`: Permitir buscar/selecionar a linha e o ponto de destino.
   - `RF02`: Capturar localização em tempo real (GPS) do passageiro.
   - `RF03`: Configurar distância mínima para disparo do alarme (ex.: 300m / 500m).
   - `RF04`: Disparar alerta sonoro/visual ao entrar no raio definido.
   - `RF05`: Permitir ativar, pausar ou cancelar o alarme.
3. Liste os **Requisitos Não Funcionais (`RNF01` a `RNF04`)**, incluindo **LGPD** (consentimento explícito para uso de GPS, sem armazenar histórico de localização desnecessário) e **usabilidade/responsividade** no celular.

### 2. Diagramas UML (`docs/diagramas/`)
**Responsáveis:** Deivison e Denyver / Pedro Eduardo
1. **Diagrama de Caso de Uso:** Ator `Passageiro` conectado aos casos de uso (*Selecionar Parada*, *Configurar Raio*, *Ativar Alarme*, *Receber Notificação*).
2. **Diagrama de Classes / Entidades:** Classes principais (`Usuario`, `Linha`, `Parada`, `AlertaProximidade`) com atributos e métodos básicos.
*(Podem usar Draw.io, Excalidraw, Mermaid no Markdown ou exportar PNG/SVG para `docs/diagramas/`.)*

### 3. Modelagem de Banco de Dados MySQL (`docs/schema.sql`)
**Responsáveis:** Kayo, Kauan e Pedro Henrique
1. Criem o arquivo `docs/schema.sql` com `CREATE TABLE` para as tabelas:
   - `usuarios` (`id`, `nome`, `email`, `senha_hash`, `criado_em`)
   - `linhas` (`id`, `codigo`, `nome`, `origem`, `destino`)
   - `paradas` (`id`, `linha_id`, `nome`, `latitude`, `longitude`, `ordem`)
   - `alertas` (`id`, `usuario_id`, `parada_id`, `raio_metros`, `ativo`, `criado_em`)
2. Definam `PRIMARY KEY`, `FOREIGN KEY` e tipos adequados (`DECIMAL(9,6)` para latitude/longitude).

### 4. Higiene de Repositório & Kanban (Boas Práticas UC12)
**Responsáveis:** Todos
1. Atualizem o `README.md` da raiz do repositório com título, integrantes, stack e links.
2. Garantam `.gitignore` (ignorando `node_modules/`, `target/`, `.env`) e criem um `.env.example` com as variáveis do MySQL (`DB_HOST`, `DB_USER`, `DB_PASS`, `DB_NAME`).
3. Movam no **Trello** todos os cards concluídos hoje para *Concluído* e deixem os próximos passos prontos para **18/12**.

---

## Checklist de Entregáveis até o Fim da Aula
- [ ] `docs/requisitos.md` commitado no GitHub oficial
- [ ] Diagramas UML (Caso de Uso + Classes) em `docs/diagramas/`
- [ ] `docs/schema.sql` validado para MySQL com PKs e FKs
- [ ] `README.md`, `.gitignore` e `.env.example` na raiz do repositório
- [ ] Quadro Trello atualizado
