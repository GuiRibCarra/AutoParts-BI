-- ============================================================
-- PROJETO: AutoParts BI
-- ARQUIVO: 05_analises_estoque.sql
-- OBJETIVO: Análises de estoque, reposição e capital investido
-- PERIODO ANALISADO: 36 meses
-- ============================================================


-- ============================================================
-- 1. VISAO GERAL DA SITUACAO DO ESTOQUE
-- Quantidade de produtos, unidades e valor investido por status
-- ============================================================

SELECT
    situacao_estoque,
    COUNT(*) AS quantidade_produtos,
    SUM(estoque_atual) AS unidades_em_estoque,
    ROUND(SUM(valor_estoque_a_custo), 2) AS valor_total_estoque
FROM autoparts_bi.vw_estoque_atual
GROUP BY situacao_estoque
ORDER BY quantidade_produtos DESC;


-- ============================================================
-- 2. PRODUTOS QUE PRECISAM DE REPOSICAO
-- Identifica produtos abaixo ou no limite do estoque minimo
-- ============================================================

SELECT
    sku,
    nome_produto,
    categoria,
    estoque_minimo,
    estoque_atual,
    estoque_minimo - estoque_atual AS quantidade_abaixo_minimo,
    situacao_estoque
FROM autoparts_bi.vw_estoque_atual
WHERE situacao_estoque = 'repor'
ORDER BY quantidade_abaixo_minimo DESC;


-- ============================================================
-- 3. PRODUTOS COM ESTOQUE IGUAL OU SUPERIOR A 3X O MINIMO
-- Identifica produtos que merecem investigacao de estoque elevado
-- ============================================================

SELECT
    sku,
    nome_produto,
    categoria,
    estoque_minimo,
    estoque_atual,
    ROUND(
        estoque_atual::NUMERIC /
        NULLIF(estoque_minimo, 0),
        2
    ) AS vezes_o_estoque_minimo,
    valor_estoque_a_custo
FROM autoparts_bi.vw_estoque_atual
WHERE estoque_atual >= estoque_minimo * 3
ORDER BY vezes_o_estoque_minimo DESC;


-- ============================================================
-- 4. COBERTURA DE ESTOQUE POR PRODUTO
-- Compara estoque atual com a media mensal de vendas
-- ============================================================

WITH vendas AS (
    SELECT
        id_produto,
        SUM(quantidade) AS unidades_vendidas
    FROM autoparts_bi.vw_vendas_detalhadas
    GROUP BY id_produto
)
SELECT
    e.sku,
    e.nome_produto,
    e.categoria,
    e.estoque_atual,
    COALESCE(v.unidades_vendidas, 0) AS unidades_vendidas,
    ROUND(
        COALESCE(v.unidades_vendidas, 0)::NUMERIC / 36,
        2
    ) AS media_vendas_mensais,
    ROUND(
        e.estoque_atual::NUMERIC /
        NULLIF(v.unidades_vendidas::NUMERIC / 36, 0),
        2
    ) AS cobertura_meses,
    e.valor_estoque_a_custo
FROM autoparts_bi.vw_estoque_atual e
LEFT JOIN vendas v
    ON e.id_produto = v.id_produto
ORDER BY cobertura_meses DESC NULLS LAST;


-- ============================================================
-- 5. COBERTURA MEDIA DE ESTOQUE POR CATEGORIA
-- Compara a cobertura media entre as categorias
-- ============================================================

WITH vendas AS (
    SELECT
        id_produto,
        SUM(quantidade) AS unidades_vendidas
    FROM autoparts_bi.vw_vendas_detalhadas
    GROUP BY id_produto
),
cobertura AS (
    SELECT
        e.categoria,
        e.sku,
        ROUND(
            e.estoque_atual::NUMERIC /
            NULLIF(v.unidades_vendidas::NUMERIC / 36, 0),
            2
        ) AS cobertura_meses
    FROM autoparts_bi.vw_estoque_atual e
    INNER JOIN vendas v
        ON e.id_produto = v.id_produto
)
SELECT
    categoria,
    COUNT(*) AS quantidade_produtos,
    ROUND(AVG(cobertura_meses), 2) AS cobertura_media_meses,
    ROUND(MIN(cobertura_meses), 2) AS menor_cobertura,
    ROUND(MAX(cobertura_meses), 2) AS maior_cobertura
FROM cobertura
GROUP BY categoria
ORDER BY cobertura_media_meses DESC;


-- ============================================================
-- 6. PRODUTOS COM COBERTURA IGUAL OU SUPERIOR A 6 MESES
-- Identifica candidatos a estoque elevado
-- ============================================================

WITH vendas AS (
    SELECT
        id_produto,
        SUM(quantidade) AS unidades_vendidas
    FROM autoparts_bi.vw_vendas_detalhadas
    GROUP BY id_produto
)
SELECT
    e.sku,
    e.nome_produto,
    e.categoria,
    e.estoque_atual,
    ROUND(
        v.unidades_vendidas::NUMERIC / 36,
        2
    ) AS media_vendas_mensais,
    ROUND(
        e.estoque_atual::NUMERIC /
        NULLIF(v.unidades_vendidas::NUMERIC / 36, 0),
        2
    ) AS cobertura_meses,
    e.valor_estoque_a_custo
FROM autoparts_bi.vw_estoque_atual e
INNER JOIN vendas v
    ON e.id_produto = v.id_produto
WHERE
    e.estoque_atual::NUMERIC /
    NULLIF(v.unidades_vendidas::NUMERIC / 36, 0) >= 6
ORDER BY cobertura_meses DESC;


-- ============================================================
-- 7. PRODUTOS SEM VENDA REGISTRADA
-- Verifica se existem produtos sem historico de vendas
-- ============================================================

SELECT
    e.sku,
    e.nome_produto,
    e.categoria,
    e.estoque_atual,
    e.estoque_minimo,
    e.valor_estoque_a_custo
FROM autoparts_bi.vw_estoque_atual e
LEFT JOIN autoparts_bi.vw_vendas_detalhadas v
    ON e.id_produto = v.id_produto
WHERE v.id_produto IS NULL
ORDER BY e.valor_estoque_a_custo DESC;


-- ============================================================
-- 8. PRODUTOS SEM VENDA NOS ULTIMOS 90 DIAS
-- Considera como referencia a ultima data de venda da base
-- ============================================================

WITH ultima_venda AS (
    SELECT
        id_produto,
        MAX(data_venda) AS data_ultima_venda
    FROM autoparts_bi.vw_vendas_detalhadas
    GROUP BY id_produto
),
data_referencia AS (
    SELECT
        MAX(data_venda) AS data_maxima
    FROM autoparts_bi.vw_vendas_detalhadas
)
SELECT
    e.sku,
    e.nome_produto,
    e.categoria,
    e.estoque_atual,
    u.data_ultima_venda,
    r.data_maxima::DATE - u.data_ultima_venda::DATE
        AS dias_sem_venda,
    e.valor_estoque_a_custo
FROM autoparts_bi.vw_estoque_atual e
INNER JOIN ultima_venda u
    ON e.id_produto = u.id_produto
CROSS JOIN data_referencia r
WHERE
    r.data_maxima::DATE - u.data_ultima_venda::DATE >= 90
ORDER BY dias_sem_venda DESC;


-- ============================================================
-- 9. CAPITAL INVESTIDO EM PRODUTOS COM ALTA COBERTURA
-- Considera produtos com pelo menos 6 meses de cobertura
-- Ordena pelo maior valor financeiro investido
-- ============================================================

WITH vendas AS (
    SELECT
        id_produto,
        SUM(quantidade) AS unidades_vendidas
    FROM autoparts_bi.vw_vendas_detalhadas
    GROUP BY id_produto
),
cobertura AS (
    SELECT
        e.id_produto,
        e.sku,
        e.nome_produto,
        e.categoria,
        e.estoque_atual,
        e.estoque_minimo,
        e.valor_estoque_a_custo,
        COALESCE(v.unidades_vendidas, 0) AS unidades_vendidas,
        ROUND(
            COALESCE(v.unidades_vendidas, 0)::NUMERIC / 36,
            2
        ) AS media_vendas_mensais,
        ROUND(
            e.estoque_atual::NUMERIC /
            NULLIF(v.unidades_vendidas::NUMERIC / 36, 0),
            2
        ) AS cobertura_meses
    FROM autoparts_bi.vw_estoque_atual e
    LEFT JOIN vendas v
        ON e.id_produto = v.id_produto
),
total_estoque AS (
    SELECT
        SUM(valor_estoque_a_custo) AS valor_total
    FROM autoparts_bi.vw_estoque_atual
)
SELECT
    c.sku,
    c.nome_produto,
    c.categoria,
    c.estoque_atual,
    c.unidades_vendidas,
    c.media_vendas_mensais,
    c.cobertura_meses,
    ROUND(c.valor_estoque_a_custo, 2)
        AS valor_estoque_a_custo,
    ROUND(
        c.valor_estoque_a_custo /
        NULLIF(t.valor_total, 0) * 100,
        2
    ) AS participacao_no_capital_estoque
FROM cobertura c
CROSS JOIN total_estoque t
WHERE c.cobertura_meses >= 6
ORDER BY c.valor_estoque_a_custo DESC;
