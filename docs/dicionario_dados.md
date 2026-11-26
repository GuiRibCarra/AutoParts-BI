# Dicionário de dados — AutoParts BI

Todos os registros desta entrega são **sintéticos**. Nenhum dado de empresa, fornecedor ou cliente real foi utilizado. Os nomes comerciais são fictícios e os clientes são identificados apenas por códigos.

## Dimensões

| Arquivo | Granularidade | Campos principais |
|---|---|---|
| `dim_categoria.csv` | Uma linha por categoria | `id_categoria`, `categoria` |
| `dim_fornecedor.csv` | Uma linha por fornecedor fictício | `id_fornecedor`, nome, cidade, UF, prazo médio de entrega |
| `dim_cliente.csv` | Uma linha por cliente fictício | `id_cliente`, código, tipo, cidade, UF, segmento |
| `dim_produto.csv` | Uma linha por produto | SKU, nome, categoria, fornecedor, preço atual, custo atual, estoque mínimo e prazo de reposição |
| `dim_data.csv` | Uma linha por dia, de 01/01/2023 a 31/12/2025 | Ano, mês, trimestre, dia da semana e fim de semana |

## Fatos

### `fato_vendas.csv`

**Granularidade:** uma linha por produto vendido dentro de uma venda. O mesmo `id_venda` pode aparecer em várias linhas, pois uma compra pode conter mais de um produto.

- `id_item_venda`: identificador único da linha.
- `id_venda`: identificador do pedido/venda; utilizar `COUNT(DISTINCT id_venda)` para contar vendas.
- `data_venda`: data da venda concluída.
- `id_cliente`, `id_produto`: chaves das dimensões.
- `quantidade`: unidades vendidas.
- `preco_unitario`: preço antes do desconto.
- `desconto_percentual`: percentual em formato decimal (por exemplo, 0.05 = 5%).
- `custo_unitario`: custo unitário de referência registrado no item.

Fórmulas sugeridas:

- Valor bruto = quantidade × preço unitário.
- Valor do desconto = valor bruto × desconto percentual.
- Faturamento líquido = valor bruto − valor do desconto.
- Custo total = quantidade × custo unitário.
- Lucro bruto estimado = faturamento líquido − custo total.

### `fato_compras.csv`

**Granularidade:** uma linha por produto recebido dentro de uma compra.

Contém identificador da compra, datas do pedido e recebimento, fornecedor, produto, quantidade e custo unitário recebido. O estoque é atualizado na data de recebimento, não na data do pedido.

### `fato_movimentacao_estoque.csv`

**Granularidade:** uma linha por evento de movimentação de um produto.

- `estoque_inicial`: saldo que abre o histórico, com quantidade positiva.
- `entrada_compra`: recebimento de mercadoria, quantidade positiva.
- `saida_venda`: saída por venda, quantidade negativa.
- `ajuste_positivo`: acerto de inventário, quantidade positiva.
- `ajuste_negativo`: acerto de inventário, quantidade negativa.

O saldo de estoque é calculado somando `quantidade_assinada` por produto. `referencia_id` liga a movimentação à venda, compra ou ajuste correspondente.

## Premissas e limitações da simulação

1. A loja é fictícia e possui uma única unidade/filial.
2. O histórico comercial cobre janeiro de 2023 a dezembro de 2025.
3. Os valores monetários estão em reais (BRL), sem impostos separados.
4. As vendas representam transações concluídas; cancelamentos e devoluções não estão incluídos nesta primeira versão.
5. As compras representam recebimentos; o pedido pode ocorrer antes da data de recebimento.
6. A reposição mensal é simplificada e planejada no início de cada mês. Não é uma simulação de compras em tempo real.
7. Os preços e custos das linhas de venda são referências sintéticas; não representam evolução histórica real de preços.
8. O faturamento líquido é calculado após descontos. Frete, impostos e despesas operacionais não foram modelados; portanto, lucro bruto não é lucro líquido.
9. Existem pequenos ajustes fictícios de inventário para permitir análises de divergência de estoque.
10. Não use os dados para decisões comerciais reais; são destinados a aprendizagem, demonstração e portfólio.
