-- ============================================================================
-- 00_criar_tabelas.sql
-- Cria as tabelas do banco de dados fictício do projeto.
-- Dialeto: SQLite (não precisa instalar servidor; use o DB Browser for SQLite).
-- Dados 100% fictícios, criados para estudo.
-- ============================================================================

DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS vendas;
DROP TABLE IF EXISTS orcamento;
DROP TABLE IF EXISTS fornecedores;
DROP TABLE IF EXISTS contas_pagar;

-- Cadastro de clientes
CREATE TABLE clientes (
    id_cliente  INTEGER PRIMARY KEY,
    nome        TEXT NOT NULL,
    segmento    TEXT,
    cidade      TEXT
);

-- Cada linha é uma venda: quantidade x preço unitário = receita da venda
CREATE TABLE vendas (
    id_venda        INTEGER PRIMARY KEY,
    data_venda      TEXT NOT NULL,          -- formato AAAA-MM-DD
    id_cliente      INTEGER NOT NULL,
    categoria       TEXT NOT NULL,
    quantidade      INTEGER NOT NULL,
    preco_unitario  REAL NOT NULL,
    custo_unitario  REAL NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes (id_cliente)
);

-- Receita orçada por mês e categoria
CREATE TABLE orcamento (
    mes             TEXT NOT NULL,          -- formato AAAA-MM
    categoria       TEXT NOT NULL,
    receita_orcada  REAL NOT NULL
);

-- Cadastro de fornecedores
CREATE TABLE fornecedores (
    id_fornecedor  INTEGER PRIMARY KEY,
    nome           TEXT NOT NULL,
    categoria      TEXT
);

-- Contas a pagar: data_pagamento vazia significa conta ainda em aberto
CREATE TABLE contas_pagar (
    id_conta         INTEGER PRIMARY KEY,
    id_fornecedor    INTEGER NOT NULL,
    data_emissao     TEXT NOT NULL,
    data_vencimento  TEXT NOT NULL,
    data_pagamento   TEXT,
    valor            REAL NOT NULL,
    centro_custo     TEXT,
    FOREIGN KEY (id_fornecedor) REFERENCES fornecedores (id_fornecedor)
);
