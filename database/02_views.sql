
-- ============================================================
-- PROJETO: AutoParts BI
-- ARQUIVO: 02_views.sql
-- OBJETIVO: Criar views para análises comerciais e de estoque
-- ============================================================

SET search_path TO autoparts_bi;


-- ============================================================
-- 1. VIEW DE VENDAS DETALHADAS
-- Faturamento, custo e lucro bruto por item de venda.
-- Valores monetários arredondados individualmente.
-- ============================================================

CREATE OR REPLACE VIEW vw_vendas_detalhadas AS
SELECT
    v.id_item_venda,
    v.id_venda,
    v.data_venda,
    v.id_cliente,
    v.id_produto,
    p.nome_produto,
    p.sku,
    c.categoria,
    v.quantidade,
    v.preco_unitario,
    v.desconto_percentual,

    ROUND(
        (v.quantidade * v.preco_unitario)::numeric,
        2
    ) AS valor_bruto,

    ROUND(
        (v.quantidade * v.preco_unitario
         * v.desconto_percentual)::numeric,
        2
    ) AS valor_desconto,

    ROUND(
        (v.quantidade * v.preco_unitario
         * (1 - v.desconto_percentual))::numeric,
        2
    ) AS faturamento_liquido,

    ROUND(
        (v.quantidade * v.custo_unitario)::numeric,
        2
    ) AS custo_total,

    ROUND(
        (v.quantidade *
         (v.preco_unitario
          * (1 - v.desconto_percentual)
          - v.custo_unitario))::numeric,
        2
    ) AS lucro_bruto

FROM fato_vendas v

JOIN dim_produto p
    ON p.id_produto = v.id_produto

JOIN dim_categoria c
    ON c.id_categoria = p.id_categoria;


-- ============================================================
-- 2. VIEW DE ESTOQUE ATUAL
-- Saldo por produto calculado pelas movimentações.
-- Produtos no mínimo ou abaixo dele são marcados como 'repor'.
-- ============================================================

CREATE OR REPLACE VIEW vw_estoque_atual AS
SELECT
    p.id_produto,
    p.sku,
    p.nome_produto,
    c.categoria,
    p.estoque_minimo,

    COALESCE(
        SUM(m.quantidade_assinada),
        0
    ) AS estoque_atual,

    CASE
        WHEN COALESCE(
            SUM(m.quantidade_assinada),
            0
        ) <= p.estoque_minimo
        THEN 'repor'
        ELSE 'estoque_regular'
    END AS situacao_estoque,

    ROUND(
        (
            COALESCE(
                SUM(m.quantidade_assinada),
                0
            ) * p.custo_unitario_atual
        )::numeric,
        2
    ) AS valor_estoque_a_custo

FROM dim_produto p

JOIN dim_categoria c
    ON c.id_categoria = p.id_categoria

LEFT JOIN fato_movimentacao_estoque m
    ON m.id_produto = p.id_produto

GROUP BY
    p.id_produto,
    p.sku,
    p.nome_produto,
    c.categoria,
    p.estoque_minimo,
    p.custo_unitario_atual;


-- ============================================================
-- 3. VIEW DE VENDAS MENSAIS
-- Resumo de vendas, unidades, faturamento e lucro por mês.
--
-- CORREÇÃO:
-- Os valores monetários são obtidos da vw_vendas_detalhadas,
-- que já aplica o arredondamento individual por item.
--
-- Isso garante consistência entre análises detalhadas,
-- análises mensais e os indicadores do Power BI.
-- ============================================================

CREATE OR REPLACE VIEW vw_vendas_mensais AS
SELECT
    DATE_TRUNC(
        'month',
        data_venda
    )::date AS mes,

    COUNT(DISTINCT id_venda) AS quantidade_vendas,

    SUM(quantidade) AS unidades_vendidas,

    SUM(faturamento_liquido) AS faturamento_liquido,

    SUM(lucro_bruto) AS lucro_bruto

FROM vw_vendas_detalhadas

GROUP BY
    DATE_TRUNC(
        'month',
        data_venda
    )::date;


-- ============================================================
-- FIM DO ARQUIVO 02_views.sql
-- ============================================================