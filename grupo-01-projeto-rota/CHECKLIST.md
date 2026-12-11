# Checklist Guia — Grupo 1 (Projeto Rota) · 11/12/2026

> Use este checklist para guiar a execução do squad durante as 3h de aula. Todos os itens abaixo usam conteúdos já vistos no curso até hoje (Requisitos, UML, MySQL, Git/GitHub, `.env` e Kanban).

## 1. Organização Inicial (15 min)
- [ ] Abrir o repositório oficial: https://github.com/deivisonfassis/projetorota
- [ ] Abrir o Trello: https://trello.com/b/tO71CnOc/scrun-startup-oniby
- [ ] Copiar os templates da pasta `templates/` para a pasta `docs/` do repositório de vocês

## 2. Documentação de Requisitos (`docs/requisitos.md`)
- [ ] Preencher `templates/requisitos-template.md` com o problema e público-alvo do **Projeto Rota**
- [ ] Definir de **6 a 8 Requisitos Funcionais (`RF`)** claros e testáveis
- [ ] Definir **Requisitos Não Funcionais (`RNF`)** incluindo LGPD (uso de GPS) e responsividade
- [ ] Definir pelo menos **3 Regras de Negócio (`RN`)** (ex.: distância padrão, comportamento sem sinal)

## 3. Diagramas UML (`docs/diagramas/`)
- [ ] Criar o **Diagrama de Caso de Uso** do Passageiro (podem usar `templates/diagramas-mermaid-template.md` ou Draw.io)
- [ ] Criar o **Diagrama de Classes / Entidades** (`Usuario`, `Linha`, `Parada`, `AlertaProximidade`)

## 4. Modelagem MySQL (`docs/schema.sql`)
- [ ] Completar `templates/schema-mysql-template.sql` com todas as colunas, tipos, `PRIMARY KEY` e `FOREIGN KEY`
- [ ] Testar ou revisar a sintaxe SQL das 4 tabelas (`usuarios`, `linhas`, `paradas`, `alertas`)

## 5. Higiene de Repositório, Entrega & Kanban (UC12)
- [ ] Criar/atualizar `README.md` na raiz do repositório com descrição, integrantes e stack
- [ ] Conferir `.gitignore` (ignorando `.env`, `node_modules/`, `target/`) e subir `.env.example` (usando `templates/.env.example`)
- [ ] **Entrega Obrigatória para Pontuação:** Fazer commit e `git push` de **tudo** para o repositório declarado no Forms (https://github.com/deivisonfassis/projetorota) até o fim da aula para verificação e pontuação do docente
- [ ] Atualizar os cards no Trello (https://trello.com/b/tO71CnOc/scrun-startup-oniby)
