-- Template de Modelagem Física (PostgreSQL) — MeuPacote
-- Salve no repositório oficial como: docs/schema.sql

CREATE TABLE IF NOT EXISTS usuarios (
  id SERIAL PRIMARY KEY,
  nome VARCHAR(120) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  senha_hash VARCHAR(255) NOT NULL,
  criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS encomendas (
  id SERIAL PRIMARY KEY,
  usuario_id INT NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
  loja VARCHAR(80) NOT NULL,
  nome_produto VARCHAR(150) NOT NULL,
  codigo_rastreio VARCHAR(80) NOT NULL,
  status VARCHAR(30) NOT NULL DEFAULT 'postado'
    CHECK (status IN ('postado', 'em_transito', 'saiu_para_entrega', 'entregue')),
  previsao_entrega DATE,
  criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS movimentacoes (
  id SERIAL PRIMARY KEY,
  encomenda_id INT NOT NULL REFERENCES encomendas(id) ON DELETE CASCADE,
  descricao VARCHAR(255) NOT NULL,
  local VARCHAR(120),
  data_evento TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
