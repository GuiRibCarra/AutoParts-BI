SET search_path TO autoparts_bi;

-- Quantidade de registros por tabela.
SELECT 'dim_categoria' AS tabela, COUNT(*) AS registros FROM dim_categoria
UNION ALL SELECT 'dim_fornecedor', COUNT(*) FROM dim_fornecedor
UNION ALL SELECT 'dim_cliente', COUNT(*) FROM dim_cliente
UNION ALL SELECT 'dim_produto', COUNT(*) FROM dim_produto
UNION ALL SELECT 'dim_data', COUNT(*) FROM dim_data
UNION ALL SELECT 'fato_vendas', COUNT(*) FROM fato_vendas
UNION ALL SELECT 'fato_compras', COUNT(*) FROM fato_compras
UNION ALL SELECT 'fato_movimentacao_estoque', COUNT(*) FROM fato_movimentacao_estoque;

-- Estoque atual: a soma não deve ser negativa.
SELECT p.id_produto, p.nome_produto, SUM(m.quantidade_assinada) AS estoque_atual
FROM dim_produto p
JOIN fato_movimentacao_estoque m ON m.id_produto = p.id_produto
GROUP BY p.id_produto, p.nome_produto
HAVING SUM(m.quantidade_assinada) < 0;

-- Produtos no estoque mínimo ou abaixo dele.
SELECT * FROM vw_estoque_atual
WHERE situacao_estoque = 'repor'
ORDER BY estoque_atual ASC;

-- Conferência rápida de vendas por ano.
SELECT EXTRACT(YEAR FROM data_venda) AS ano,
       COUNT(DISTINCT id_venda) AS vendas,
       SUM(quantidade) AS unidades,
       ROUND(SUM(quantidade * preco_unitario * (1 - desconto_percentual))::numeric, 2) AS faturamento
FROM fato_vendas
GROUP BY EXTRACT(YEAR FROM data_venda)
ORDER BY ano;
