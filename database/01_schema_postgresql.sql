-- Esquema inicial do AutoParts BI para PostgreSQL.
-- Execute este arquivo uma única vez em um banco vazio.

CREATE SCHEMA IF NOT EXISTS autoparts_bi;
SET search_path TO autoparts_bi;

CREATE TABLE IF NOT EXISTS dim_categoria (
    id_categoria INTEGER PRIMARY KEY,
    categoria VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS dim_fornecedor (
    id_fornecedor INTEGER PRIMARY KEY,
    nome_fornecedor VARCHAR(150) NOT NULL,
    cidade VARCHAR(100),
    uf CHAR(2),
    prazo_medio_entrega_dias INTEGER CHECK (prazo_medio_entrega_dias >= 0)
);

CREATE TABLE IF NOT EXISTS dim_cliente (
    id_cliente INTEGER PRIMARY KEY,
    codigo_cliente VARCHAR(30) NOT NULL UNIQUE,
    tipo_cliente VARCHAR(30) NOT NULL,
    cidade VARCHAR(100),
    uf CHAR(2),
    segmento VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS dim_produto (
    id_produto INTEGER PRIMARY KEY,
    sku VARCHAR(30) NOT NULL UNIQUE,
    nome_produto VARCHAR(180) NOT NULL,
    id_categoria INTEGER NOT NULL REFERENCES dim_categoria(id_categoria),
    id_fornecedor INTEGER NOT NULL REFERENCES dim_fornecedor(id_fornecedor),
    preco_venda_atual NUMERIC(12,2) NOT NULL CHECK (preco_venda_atual >= 0),
    custo_unitario_atual NUMERIC(12,2) NOT NULL CHECK (custo_unitario_atual >= 0),
    estoque_minimo INTEGER NOT NULL CHECK (estoque_minimo >= 0),
    prazo_reposicao_dias INTEGER NOT NULL CHECK (prazo_reposicao_dias >= 0),
    ativo BOOLEAN NOT NULL
);

CREATE TABLE IF NOT EXISTS dim_data (
    data DATE PRIMARY KEY,
    ano SMALLINT NOT NULL,
    mes_numero SMALLINT NOT NULL CHECK (mes_numero BETWEEN 1 AND 12),
    mes_nome VARCHAR(20) NOT NULL,
    trimestre SMALLINT NOT NULL CHECK (trimestre BETWEEN 1 AND 4),
    dia SMALLINT NOT NULL CHECK (dia BETWEEN 1 AND 31),
    dia_semana VARCHAR(20) NOT NULL,
    fim_de_semana BOOLEAN NOT NULL
);

-- Granularidade: uma linha por produto vendido dentro de uma venda.
CREATE TABLE IF NOT EXISTS fato_vendas (
    id_item_venda BIGINT PRIMARY KEY,
    id_venda VARCHAR(40) NOT NULL,
    data_venda DATE NOT NULL,
    id_cliente INTEGER NOT NULL REFERENCES dim_cliente(id_cliente),
    id_produto INTEGER NOT NULL REFERENCES dim_produto(id_produto),
    quantidade INTEGER NOT NULL CHECK (quantidade > 0),
    preco_unitario NUMERIC(12,2) NOT NULL CHECK (preco_unitario >= 0),
    desconto_percentual NUMERIC(6,4) NOT NULL CHECK (desconto_percentual BETWEEN 0 AND 1),
    custo_unitario NUMERIC(12,2) NOT NULL CHECK (custo_unitario >= 0)
);

-- Granularidade: uma linha por produto recebido em uma compra.
CREATE TABLE IF NOT EXISTS fato_compras (
    id_item_compra BIGINT PRIMARY KEY,
    id_compra VARCHAR(50) NOT NULL,
    data_pedido DATE NOT NULL,
    data_recebimento DATE NOT NULL,
    id_fornecedor INTEGER NOT NULL REFERENCES dim_fornecedor(id_fornecedor),
    id_produto INTEGER NOT NULL REFERENCES dim_produto(id_produto),
    quantidade INTEGER NOT NULL CHECK (quantidade > 0),
    custo_unitario NUMERIC(12,2) NOT NULL CHECK (custo_unitario >= 0),
    CHECK (data_recebimento >= data_pedido)
);

-- Granularidade: uma linha por evento de movimentação de um produto.
-- Quantidade positiva = entrada; quantidade negativa = saída.
CREATE TABLE IF NOT EXISTS fato_movimentacao_estoque (
    id_movimentacao BIGINT PRIMARY KEY,
    data_movimento DATE NOT NULL,
    id_produto INTEGER NOT NULL REFERENCES dim_produto(id_produto),
    tipo_movimento VARCHAR(40) NOT NULL,
    quantidade_assinada INTEGER NOT NULL CHECK (quantidade_assinada <> 0),
    referencia_id VARCHAR(60),
    custo_unitario NUMERIC(12,2) NOT NULL CHECK (custo_unitario >= 0),
    observacao VARCHAR(250)
);

CREATE INDEX IF NOT EXISTS idx_vendas_data ON fato_vendas(data_venda);
CREATE INDEX IF NOT EXISTS idx_vendas_produto ON fato_vendas(id_produto);
CREATE INDEX IF NOT EXISTS idx_compras_recebimento ON fato_compras(data_recebimento);
CREATE INDEX IF NOT EXISTS idx_movimento_data_produto ON fato_movimentacao_estoque(data_movimento, id_produto);
