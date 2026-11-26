-- ============================================
-- AUTOPARTS BI
-- 04 - ANALISES COMERCIAIS
-- ============================================

-- ============================================
-- 1. Indicadores gerais de desempenho comercial
-- Faturamento, vendas, ticket medio, lucro e margem.
-- ============================================

SELECT
    COUNT(*) AS total_vendas,
    SUM(valor_venda) AS faturamento_total,
    ROUND(AVG(valor_venda), 2) AS ticket_medio,
    SUM(lucro_venda) AS lucro_bruto_total,
    ROUND(
        SUM(lucro_venda) / SUM(valor_venda) * 100,
        2
    ) AS margem_bruta_percentual
FROM (
    SELECT
        id_venda,
        SUM(faturamento_liquido) AS valor_venda,
        SUM(lucro_bruto) AS lucro_venda
    FROM autoparts_bi.vw_vendas_detalhadas
    GROUP BY id_venda
) AS vendas;


-- ============================================
-- 2. Ranking dos produtos mais vendidos
-- ============================================

SELECT
    sku,
    nome_produto,
    categoria,
    SUM(quantidade) AS quantidade_vendida,
    SUM(faturamento_liquido) AS faturamento_total
FROM autoparts_bi.vw_vendas_detalhadas
GROUP BY sku, nome_produto, categoria
ORDER BY quantidade_vendida DESC
LIMIT 10;


-- ============================================
-- 3. Ranking dos produtos por faturamento
-- ============================================

SELECT
    sku,
    nome_produto,
    categoria,
    SUM(quantidade) AS quantidade_vendida,
    ROUND(SUM(faturamento_liquido), 2) AS faturamento_total
FROM autoparts_bi.vw_vendas_detalhadas
GROUP BY sku, nome_produto, categoria
ORDER BY faturamento_total DESC
LIMIT 10;


-- ============================================
-- 4. Ranking dos produtos por lucro bruto
-- ============================================

SELECT
    sku,
    nome_produto,
    categoria,
    SUM(quantidade) AS quantidade_vendida,
    ROUND(SUM(lucro_bruto), 2) AS lucro_total
FROM autoparts_bi.vw_vendas_detalhadas
GROUP BY sku, nome_produto, categoria
ORDER BY lucro_total DESC
LIMIT 10;

-- ============================================
-- 5. Desempenho comercial por categoria
-- ============================================

SELECT
    categoria,
    SUM(quantidade) AS quantidade_vendida,
    ROUND(SUM(faturamento_liquido), 2) AS faturamento_total,
    ROUND(SUM(lucro_bruto), 2) AS lucro_bruto,
    ROUND(
        SUM(lucro_bruto) /
        NULLIF(SUM(faturamento_liquido), 0) * 100,
        2
    ) AS margem_percentual
FROM autoparts_bi.vw_vendas_detalhadas
GROUP BY categoria
ORDER BY faturamento_total DESC;

-- ============================================
-- 6. Participação das categorias no faturamento
-- ============================================

SELECT
    categoria,
    ROUND(SUM(faturamento_liquido), 2) AS faturamento,
    ROUND(
        SUM(faturamento_liquido) * 100 /
        SUM(SUM(faturamento_liquido)) OVER (),
        2
    ) AS participacao_percentual
FROM autoparts_bi.vw_vendas_detalhadas
GROUP BY categoria
ORDER BY faturamento DESC;

-- ============================================
-- 7. Análise de margem dos produtos de Arrefecimento
-- ============================================

SELECT
    nome_produto,
    SUM(quantidade) AS quantidade_vendida,
    ROUND(SUM(faturamento_liquido), 2) AS faturamento,
    ROUND(SUM(custo_total), 2) AS custo,
    ROUND(SUM(lucro_bruto), 2) AS lucro,
    ROUND(
        SUM(lucro_bruto) /
        NULLIF(SUM(faturamento_liquido), 0) * 100,
        2
    ) AS margem_percentual
FROM autoparts_bi.vw_vendas_detalhadas
WHERE categoria = 'Arrefecimento'
GROUP BY nome_produto
ORDER BY margem_percentual ASC;

-- ============================================
-- 8. Relação entre custo e faturamento por categoria
-- ============================================

SELECT
    categoria,
    ROUND(SUM(faturamento_liquido), 2) AS faturamento,
    ROUND(SUM(custo_total), 2) AS custo,
    ROUND(SUM(lucro_bruto), 2) AS lucro,
    ROUND(
        SUM(custo_total) /
        NULLIF(SUM(faturamento_liquido), 0) * 100,
        2
    ) AS custo_sobre_faturamento
FROM autoparts_bi.vw_vendas_detalhadas
GROUP BY categoria
ORDER BY custo_sobre_faturamento DESC;

-- ============================================
-- 9. Produtos de Arrefecimento que mais geram lucro
-- ============================================

SELECT
    nome_produto,
    SUM(quantidade) AS quantidade_vendida,
    ROUND(SUM(faturamento_liquido), 2) AS faturamento,
    ROUND(SUM(lucro_bruto), 2) AS lucro,
    ROUND(
        SUM(lucro_bruto) /
        NULLIF(SUM(faturamento_liquido), 0) * 100,
        2
    ) AS margem_percentual
FROM autoparts_bi.vw_vendas_detalhadas
WHERE categoria = 'Arrefecimento'
GROUP BY nome_produto
ORDER BY lucro DESC
LIMIT 10;

-- ============================================
-- 10. Produtos de Arrefecimento com menor margem
-- ============================================

SELECT
    nome_produto,
    SUM(quantidade) AS quantidade_vendida,
    ROUND(SUM(faturamento_liquido), 2) AS faturamento,
    ROUND(SUM(lucro_bruto), 2) AS lucro,
    ROUND(
        SUM(lucro_bruto) /
        NULLIF(SUM(faturamento_liquido), 0) * 100,
        2
    ) AS margem_percentual
FROM autoparts_bi.vw_vendas_detalhadas
WHERE categoria = 'Arrefecimento'
GROUP BY nome_produto
HAVING SUM(faturamento_liquido) > 0
ORDER BY margem_percentual ASC, faturamento DESC
LIMIT 10;

-- ============================================
-- 11. Participação dos produtos no lucro de Arrefecimento
-- ============================================

WITH produtos AS (
    SELECT
        sku,
        nome_produto,
        SUM(quantidade) AS quantidade_vendida,
        SUM(faturamento_liquido) AS faturamento,
        SUM(custo_total) AS custo,
        SUM(lucro_bruto) AS lucro,
        SUM(lucro_bruto) /
            NULLIF(SUM(faturamento_liquido), 0) * 100
            AS margem_percentual
    FROM autoparts_bi.vw_vendas_detalhadas
    WHERE categoria = 'Arrefecimento'
    GROUP BY sku, nome_produto
),
total_categoria AS (
    SELECT
        SUM(lucro_bruto) AS lucro_total_categoria
    FROM autoparts_bi.vw_vendas_detalhadas
    WHERE categoria = 'Arrefecimento'
)
SELECT
    p.nome_produto,
    p.quantidade_vendida,
    ROUND(p.faturamento, 2) AS faturamento,
    ROUND(p.custo, 2) AS custo,
    ROUND(p.lucro, 2) AS lucro,
    ROUND(p.margem_percentual, 2) AS margem_percentual,
    ROUND(
        p.lucro / NULLIF(t.lucro_total_categoria, 0) * 100,
        2
    ) AS participacao_lucro_categoria
FROM produtos p
CROSS JOIN total_categoria t
WHERE p.margem_percentual < 40
ORDER BY p.lucro DESC
LIMIT 15;

-- ============================================
-- 12. Evolução mensal das vendas
-- ============================================

SELECT
    mes,
    quantidade_vendas,
    unidades_vendidas,
    ROUND(faturamento_liquido, 2) AS faturamento,
    ROUND(lucro_bruto, 2) AS lucro
FROM autoparts_bi.vw_vendas_mensais
ORDER BY mes;

-- ============================================
-- 13. Cinco melhores e piores meses de faturamento
-- ============================================

SELECT
    mes,
    quantidade_vendas,
    unidades_vendidas,
    ROUND(faturamento_liquido, 2) AS faturamento
FROM autoparts_bi.vw_vendas_mensais
ORDER BY faturamento_liquido DESC
LIMIT 5;

SELECT
    mes,
    quantidade_vendas,
    unidades_vendidas,
    ROUND(faturamento_liquido, 2) AS faturamento
FROM autoparts_bi.vw_vendas_mensais
ORDER BY faturamento_liquido ASC
LIMIT 5;

-- ============================================
-- 14. Desempenho comercial anual
-- ============================================

SELECT
    EXTRACT(YEAR FROM mes) AS ano,
    SUM(quantidade_vendas) AS total_vendas,
    SUM(unidades_vendidas) AS unidades_vendidas,
    ROUND(SUM(faturamento_liquido), 2) AS faturamento_anual,
    ROUND(SUM(lucro_bruto), 2) AS lucro_anual
FROM autoparts_bi.vw_vendas_mensais
GROUP BY EXTRACT(YEAR FROM mes)
ORDER BY ano;

-- ============================================
-- 15. Crescimento percentual anual
-- ============================================

WITH faturamento_anual AS (
    SELECT
        EXTRACT(YEAR FROM mes)::INTEGER AS ano,
        SUM(faturamento_liquido) AS faturamento
    FROM autoparts_bi.vw_vendas_mensais
    GROUP BY EXTRACT(YEAR FROM mes)
),
comparacao AS (
    SELECT
        ano,
        faturamento,
        LAG(faturamento) OVER (ORDER BY ano) AS faturamento_anterior
    FROM faturamento_anual
)
SELECT
    ano,
    ROUND(faturamento, 2) AS faturamento_atual,
    ROUND(faturamento_anterior, 2) AS faturamento_anterior,
    ROUND(
        (faturamento - faturamento_anterior) /
        NULLIF(faturamento_anterior, 0) * 100,
        2
    ) AS crescimento_percentual
FROM comparacao
ORDER BY ano;

-- ============================================
-- 16. Análise de sazonalidade mensal
-- ============================================

SELECT
    EXTRACT(MONTH FROM mes)::INTEGER AS numero_mes,
    TO_CHAR(mes, 'TMMonth') AS nome_mes,
    ROUND(AVG(faturamento_liquido), 2) AS media_faturamento,
    ROUND(AVG(quantidade_vendas), 2) AS media_vendas,
    ROUND(AVG(unidades_vendidas), 2) AS media_unidades
FROM autoparts_bi.vw_vendas_mensais
GROUP BY
    EXTRACT(MONTH FROM mes),
    TO_CHAR(mes, 'TMMonth')
ORDER BY numero_mes;