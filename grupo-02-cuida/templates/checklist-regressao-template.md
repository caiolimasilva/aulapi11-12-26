# Checklist de Teste de Regressão & Segurança — Cuida

> Preencher após concluir a revisão da Landing Page e a integração Python + MySQL.

| ID | Cenário Testado | Resultado Esperado | Status (`Passou` / `Falhou`) | Observação |
| :--- | :--- | :--- | :---: | :--- |
| **TR-01** | Abrir Landing Page em Desktop (`1280px`) | Layout alinhado, imagens carregando, sem erro no Console | | |
| **TR-02** | Abrir Landing Page em Mobile (`360px`) | Sem barra de rolagem horizontal, botões clicáveis | | |
| **TR-03** | Enviar formulário com campo vazio | Exibe aviso claro sem travar a página | | |
| **TR-04** | Chamar rota Python via `fetch()` | Retorna JSON válido sem erro de CORS | | |
| **TR-05** | Forçar erro no Python (ex.: ID inexistente) | Retorna `404`/`400`/`500` amigável **sem exibir traceback** | | |
| **TR-06** | Conferir `.gitignore` e código Python | Nenhuma senha do MySQL visível no GitHub | | |
