# Entregáveis do Projeto Integrador — Encontro de 11/12/2026 (3h)

> Guia prático por squad baseado nas respostas do formulário da turma e nos conteúdos das UCs já trabalhadas (Requisitos, UML, Banco de Dados, Front/Back, Testes e UC12 — Manutenção, Versionamento, Logs, CI/Secrets).
> **Duração da execução em sala:** 3 horas (180 min)

---

## Roteiro de Condução (3h)

> [!IMPORTANT]
> **Regra de Entrega e Pontuação:** Todos os entregáveis de hoje devem ser **commitados e enviados (`git push`) exclusivamente para o repositório oficial no GitHub que cada grupo declarou no Google Forms** até o fim da aula, para que o docente possa verificar e pontuar. Trabalhos apenas locais ou fora do repositório oficial não serão contabilizados.

- **00–15 min:** Alinhamento geral e entrega dos checklists específicos por grupo.
- **15–150 min:** Execução prática em squad no VS Code, GitHub e Trello (com apoio do docente nos bloqueios técnicos).
- **150–180 min:** Checkpoint de entrega (cada grupo mostra o repositório atualizado + quadro Kanban + evidências do dia).

---

## Grupo 1 — Projeto Rota
**Integrantes:** Deivison, Kayo, Kauan, Pedro Henrique, Pedro Eduardo, Denyer  
**Stack:** ReactJS · Spring Boot · MySQL · Trello · [GitHub](https://github.com/deivisonfassis/projetorota)  
**Estágio atual:** Ideação / Levantamento de requisitos  
**Bloqueio informado:** Necessidade de aprender as tecnologias antes de implementar.

### Entregáveis Obrigatórios de Hoje (3h)
1. **Documento de Requisitos e Escopo (`docs/requisitos.md`)** *(Deivison + apoio do squad)*
   - Descrição do problema e fluxo principal do passageiro.
   - Lista numerada de **Requisitos Funcionais** (`RF01`..`RF08`, ex.: cadastrar linha/parada, ativar alarme por raio de distância, disparar alerta).
   - Lista de **Requisitos Não Funcionais** (`RNF`, ex.: tempo de resposta, permissão de GPS/LGPD, compatibilidade mobile/web).
2. **Diagramas UML (`docs/diagramas/`)** *(Deivison / Denyver)*
   - **Diagrama de Caso de Uso** (Ator: Passageiro ↔ casos de uso do alarme de proximidade).
   - **Diagrama de Classes / Entidades** representando os objetos principais do sistema.
3. **Modelagem de Banco de Dados MySQL (`docs/schema.sql`)** *(Kayo, Kauan e Pedro Henrique)*
   - Script SQL com `CREATE TABLE` das entidades principais (`usuarios`, `linhas`, `paradas`, `alertas`), definindo tipos, `PRIMARY KEY` e `FOREIGN KEY`.
4. **Estrutura Inicial & Boas Práticas UC12 no GitHub + Trello** *(Todos)*
   - `README.md` inicial com visão do projeto e stack.
   - `.gitignore` + `.env.example` (garantindo que senhas do MySQL nunca entrem no Git).
   - Cards da Sprint de hoje movidos e atualizados no [Trello](https://trello.com/b/tO71CnOc/scrun-startup-oniby).

---

## Grupo 2 — Cuida
**Integrantes:** Kayk, Tarso, Rosa, Thiago, Jefferson, Guilherme  
**Stack:** HTML5, CSS3, JavaScript · Python · MySQL · Figma · [GitHub](https://github.com/StartupCuida)  
**Estágio atual:** MVP funcional pronto para testes e refinamentos  
**Bloqueio informado:** Lógica por trás da integração entre linguagens (JS ↔ Python ↔ MySQL).

### Entregáveis Obrigatórios de Hoje (3h)
1. **Revisão e Refatoração da Landing Page Inicial** *(Kayk, Jeff, Rosa)*
   - Fazer *Code Review* aplicando práticas da **UC12**: remover código comentado/morto, padronizar classes/nomes, corrigir quebras de responsividade e validar formulários no JS.
   - Registrar as melhorias em commits semânticos (`refactor:`, `fix:`) via Pull Request.
2. **Mapa & Teste de Integração Front ↔ Back (`docs/contrato-api.md`)** *(Thiago, Tarso, Guilherme + Rosa)*
   - Documentar e testar **pelo menos 3 rotas reais** entre o Front-End (`fetch` em JS) e o Back-End (Python + MySQL), especificando URL, método HTTP, JSON de entrada e JSON de saída.
   - Validar headers/CORS e tratamento de erro HTTP (`400`/`404`/`500` sem expor stack trace ao usuário).
3. **Blindagem de Segurança, Logs & Regressão (UC12)** *(Thiago, Tarso, Guilherme)*
   - Garantir que credenciais do MySQL estejam em variáveis de ambiente (`.env` ignorado no `.gitignore` + `.env.example` versionado).
   - Adicionar logs estruturados de erro no Python e executar **1 checklist de teste de regressão** após a revisão da Landing Page.
4. **Atualização do Kanban** *(Todos)*
   - Atualizar cards concluídos e bloqueios no [Trello](https://trello.com/b/QXPZ6G34/scrum-roseira-hestyx) / GitHub Projects.

---

## Grupo 3 — MeuPacote
**Integrantes:** Lucas, Abraão, Moisés, Jadson  
**Stack:** React Native + Expo · Node.js/Express · PostgreSQL · Postman · [GitHub](https://github.com/Lucas-silvasoares/MeuPacote)  
**Estágio atual:** Ideação / Levantamento de requisitos  
**Bloqueio informado:** Dificuldade no sistema mobile *(na próxima semana 15–22/12 haverá intensivão prático de React Native + Expo!)*.

### Entregáveis Obrigatórios de Hoje (3h)
1. **Documento de Visão e Escopo (`docs/visao-e-escopo.md`)** *(Lucas + Moisés)*
   - Problema real, público-alvo e objetivos do aplicativo.
   - **Requisitos Funcionais** (`RF`: cadastro/login, cadastro de encomenda com loja/código, listagem por status, atualização de rastreio, notificações) e **Não Funcionais** (`RNF`: LGPD, proteção de token JWT, tempo de resposta).
   - Organização das etapas de desenvolvimento (alinhado ao cronograma do Forms).
2. **Modelagem do Banco PostgreSQL (`docs/schema.sql`)** *(Abraão)*
   - Diagrama ER + script SQL (`usuarios`, `encomendas`, `movimentacoes`) com chaves primárias, estrangeiras e status padronizados.
3. **Contrato da API REST + Coleção Postman (`docs/contrato-api.md`)** *(Lucas e Jadson)*
   - Definir os contratos JSON que o app Expo vai consumir na semana que vem (`POST /auth/login`, `GET /encomendas`, `POST /encomendas`, `PATCH /encomendas/:id`, `DELETE /encomendas/:id`).
   - Iniciar o esqueleto da API Express com `.env.example`, `.gitignore` e endpoint `/health` (prática UC12).
4. **Organização GitHub + Trello** *(Todos)*
   - Subir toda a documentação de hoje para o repositório oficial e atualizar os cards no [Trello](https://trello.com/b/JyFCjJ40).

---

## Critério de Check Final (Últimos 30 min)
Cada squad apresenta em **5 minutos**:
1. Link dos novos arquivos/commits no **GitHub** (feitos hoje).
2. Quadro **Trello/Kanban** atualizado com o que foi concluído.
3. Principal dúvida técnica destravada (ou próxima ação para a entrega de **18/12**).
