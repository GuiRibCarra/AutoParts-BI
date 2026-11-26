# Métricas de negócio — AutoParts BI

| Indicador | Definição inicial | Cuidado na interpretação |
|---|---|---|
| Faturamento bruto | Soma de quantidade × preço unitário | Antes de descontos |
| Faturamento líquido | Soma de quantidade × preço unitário × (1 − desconto) | Não desconta impostos ou despesas operacionais |
| Vendas | Contagem distinta de `id_venda` | Não contar linhas de venda |
| Unidades vendidas | Soma de `quantidade` em vendas | Diferenciar unidades de número de pedidos |
| Ticket médio | Faturamento líquido ÷ vendas distintas | Vendas deve ser maior que zero |
| Custo das mercadorias vendidas (CMV) | Soma de quantidade × custo unitário vendido | Custo de referência da simulação |
| Lucro bruto estimado | Faturamento líquido − CMV | Não é lucro líquido |
| Margem bruta | Lucro bruto ÷ faturamento líquido | Tratar faturamento igual a zero |
| Estoque atual | Soma das quantidades assinadas nas movimentações | Conferir o período e a data de corte |
| Estoque baixo | Estoque atual menor ou igual ao estoque mínimo | O limite deve ser definido pelo negócio |
| Giro de estoque | CMV do período ÷ estoque médio valorizado no período | Numerador e denominador devem usar o mesmo período e critério de custo |
| Cobertura de estoque | Estoque atual ÷ demanda média diária | Definir janela de demanda; demanda intermitente exige cuidado |
| Produto sem saída recente | Produto sem venda na janela de dias escolhida | Ausência de venda não significa necessariamente obsolescência |

## Decisões que serão feitas durante o projeto

- Qual janela de tempo será usada para classificar produtos parados (por exemplo, 60, 90 ou 120 dias).
- Como calcular estoque médio: média dos saldos diários ou média entre saldo inicial e final.
- Como tratar produtos com demanda igual a zero ao calcular cobertura.
- Como comparar períodos incompletos e períodos completos.
- Como separar sazonalidade, crescimento e eventos ocasionais.
