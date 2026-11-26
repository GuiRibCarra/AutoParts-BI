# AutoParts BI — Insights e Recomendações de Negócio

## 1. Resumo Executivo

O projeto **AutoParts BI** tem como objetivo analisar o desempenho comercial e a gestão de estoque de uma empresa fictícia do setor de autopeças.

Foram utilizados dados sintéticos referentes ao período de 2023 a 2025, abrangendo vendas, produtos, categorias, fornecedores, clientes, compras e movimentações de estoque.

As análises foram desenvolvidas utilizando **Python, PostgreSQL, SQL, Power BI e DAX**, com foco em transformar dados operacionais em informações úteis para a tomada de decisão.

O trabalho foi organizado em três painéis:

1. **Visão Geral:** indicadores de faturamento, vendas, lucratividade e estoque.
2. **Análise Comercial:** desempenho de categorias, produtos, margem bruta e rankings.
3. **Análise de Estoque:** reposição, cobertura, valor em estoque e produtos críticos.

### Principais indicadores

| Indicador | Resultado |
|---|---:|
| Faturamento líquido total | R$ 49.665.545,26 |
| Lucro bruto total | R$ 17.981.144,10 |
| Margem bruta geral | 36,20% |
| Quantidade de vendas | 14.183 |
| Ticket médio | R$ 3.501,77 |
| Produtos cadastrados | 200 |
| Valor total em estoque | R$ 966.345,78 |
| Unidades em estoque | 4.317 |
| Produtos classificados para reposição | 13 |
| Produtos com cobertura ≥ 6 meses | 9 |

Esses resultados representam uma empresa simulada e não devem ser interpretados como indicadores de um estabelecimento real.

---

## 2. Análise de Desempenho Comercial

### 2.1 Evolução do faturamento

O faturamento líquido apresentou crescimento ao longo dos três anos analisados.

| Ano | Faturamento líquido | Crescimento anual |
|---|---:|---:|
| 2023 | R$ 16.341.902,75 | — |
| 2024 | R$ 16.547.959,47 | 1,26% |
| 2025 | R$ 16.775.683,04 | 1,38% |

**Insight:** o faturamento apresenta crescimento contínuo, porém em ritmo moderado.

**Interpretação:** embora os resultados indiquem estabilidade e expansão das receitas, o crescimento percentual relativamente baixo sugere a necessidade de investigar oportunidades de melhoria comercial.

**Recomendações:**

- Monitorar o crescimento do faturamento por categoria e produto.
- Investigar oportunidades de aumento do ticket médio.
- Identificar produtos com maior contribuição para o faturamento e lucro.
- Avaliar estratégias comerciais direcionadas às categorias de maior potencial.

Os dados disponíveis não permitem atribuir o crescimento a fatores específicos, como preços, campanhas ou mudanças no mercado.

### 2.2 Rentabilidade geral

Durante o período analisado, a empresa simulada apresentou:

- **Faturamento líquido:** R$ 49.665.545,26.
- **Lucro bruto:** R$ 17.981.144,10.
- **Margem bruta:** 36,20%.

A margem bruta representa a relação entre o lucro bruto e o faturamento líquido.

**Insight:** aproximadamente 36,20% do faturamento líquido corresponde ao lucro bruto após considerar os custos dos produtos vendidos.

**Interpretação:** a empresa apresenta resultado bruto positivo, mas isso não representa necessariamente lucro líquido.

**Recomendações:**

- Acompanhar a evolução da margem bruta ao longo do tempo.
- Comparar margens entre produtos e categorias.
- Investigar produtos com faturamento elevado e baixa margem.
- Avaliar os impactos de custos de aquisição e descontos comerciais.

**Limitação:** o lucro bruto não considera despesas administrativas, operacionais, tributárias e financeiras. Portanto, não é possível concluir a rentabilidade líquida do negócio.

---

## 3. Desempenho por Categoria

### 3.1 Faturamento e margem bruta

As categorias apresentam diferenças relevantes de faturamento e rentabilidade.

| Categoria | Faturamento líquido | Margem bruta |
|---|---:|---:|
| Transmissão | R$ 13.167.649,11 | 35,96% |
| Arrefecimento | R$ 7.024.718,65 | 33,23% |
| Motor | R$ 6.810.669,42 | 39,97% |
| Elétrica | R$ 6.354.499,00 | 36,09% |
| Suspensão e Direção | R$ 6.300.308,17 | 35,08% |
| Acessórios | R$ 4.499.067,41 | 35,73% |
| Freios | R$ 3.754.177,33 | 37,56% |
| Filtros e Lubrificantes | R$ 1.754.456,17 | 38,11% |

### 3.2 Transmissão — Maior faturamento

A categoria Transmissão apresentou faturamento de aproximadamente R$ 13,17 milhões, liderando as vendas no período analisado.

**Insight:** Transmissão é a categoria com maior contribuição para a receita total.

**Interpretação:** seu desempenho financeiro torna essa categoria relevante para o acompanhamento comercial e para o planejamento de estoque.

**Recomendações:**

- Monitorar a disponibilidade dos produtos mais vendidos.
- Acompanhar a margem bruta individual dos produtos da categoria.
- Avaliar o histórico de demanda para orientar decisões de reposição.
- Investigar oportunidades de melhoria de rentabilidade.

### 3.3 Motor — Maior margem bruta

A categoria Motor apresentou margem bruta de **39,97%**, a maior entre as oito categorias analisadas.

**Insight:** Motor possui a maior rentabilidade bruta percentual entre as categorias.

**Interpretação:** uma categoria pode apresentar margem superior mesmo sem liderar o faturamento absoluto.

**Recomendações:**

- Identificar quais produtos contribuem mais para a margem da categoria.
- Investigar possibilidades de crescimento das vendas sem comprometer a rentabilidade.
- Monitorar custos e descontos para preservar as margens.

### 3.4 Arrefecimento — Menor margem bruta

Arrefecimento apresentou:

- Faturamento líquido: R$ 7.024.718,65.
- Lucro bruto: R$ 2.334.433,24.
- Margem bruta: 33,23%.

**Insight:** apesar de apresentar faturamento relevante, Arrefecimento possui a menor margem bruta entre as categorias.

**Interpretação:** o volume financeiro gerado pela categoria não se traduz proporcionalmente na maior rentabilidade.

**Recomendações:**

- Identificar produtos com menor margem e maior participação no faturamento.
- Investigar a composição dos custos e descontos.
- Comparar a contribuição financeira dos produtos antes de propor alterações de preços.
- Avaliar oportunidades de negociação com fornecedores.

Não é possível afirmar que os preços estejam incorretos ou que os custos sejam excessivos apenas com base na margem observada.

---

## 4. Análise Temporal e Sazonalidade

O histórico contém 36 meses de vendas, entre janeiro de 2023 e dezembro de 2025.

As consultas SQL indicaram que:

- Novembro apresentou o maior faturamento médio mensal entre os meses do calendário.
- Janeiro apresentou o menor faturamento médio mensal.
- O faturamento anual aumentou de 2023 para 2024 e novamente de 2024 para 2025.

**Insight:** existem indícios de comportamento sazonal no faturamento, com maior desempenho em novembro e menor desempenho em janeiro.

**Interpretação:** o padrão pode ser relevante para decisões de compras, estoque e planejamento comercial.

**Recomendações:**

- Monitorar o comportamento mensal da demanda.
- Investigar quais categorias contribuem para os resultados de novembro.
- Considerar possíveis variações sazonais no planejamento de reposição.
- Comparar períodos equivalentes antes de tomar decisões de expansão de estoque.

**Limitação:** três anos de observações permitem identificar tendências iniciais, mas não são suficientes para comprovar um padrão sazonal permanente ou determinar suas causas.

---

## 5. Análise de Estoque

### 5.1 Situação geral

A posição de estoque calculada a partir das movimentações apresenta:

| Indicador | Resultado |
|---|---:|
| Produtos cadastrados | 200 |
| Unidades em estoque | 4.317 |
| Valor total em estoque | R$ 966.345,78 |
| Produtos com estoque regular | 187 |
| Produtos classificados para reposição | 13 |
| Percentual para reposição | 6,50% |

**Insight:** a maior parte dos produtos está acima do estoque mínimo definido.

Entretanto, 13 produtos merecem acompanhamento por estarem no limite ou abaixo desse estoque mínimo.

### 5.2 Produtos que precisam de reposição

Entre os 13 produtos classificados como `repor`:

- 6 estão abaixo do estoque mínimo.
- 7 estão exatamente no estoque mínimo.
- O déficit acumulado dos produtos abaixo do mínimo é de 9 unidades.
- O grupo possui 119 unidades em estoque.
- Seu valor em estoque corresponde a R$ 17.380,91.

Alguns dos produtos com déficit são:

| SKU | Produto | Déficit |
|---|---|---:|
| AP-0199 | Moldura de painel — Linha Premium | 3 |
| AP-0095 | Sensor de estacionamento — Linha Econômica | 2 |
| AP-0107 | Cabo de embreagem — Linha B | 1 |
| AP-0042 | Parafuso de roda — Linha B | 1 |
| AP-0141 | Aditivo para combustível — Linha A | 1 |
| AP-0193 | Extintor veicular — Linha C | 1 |

**Insight:** o grupo de reposição contém diferentes níveis de criticidade operacional.

**Interpretação:** produtos abaixo do mínimo merecem uma avaliação prioritária, enquanto produtos exatamente no limite devem ser acompanhados para evitar futuras rupturas.

**Recomendações:**

- Priorizar a análise dos seis produtos abaixo do estoque mínimo.
- Consultar prazos de entrega e disponibilidade dos fornecedores.
- Avaliar a demanda histórica antes de definir quantidades de compra.
- Acompanhar produtos exatamente no mínimo para antecipar necessidades de reposição.

O déficit calculado indica quantas unidades faltam para atingir o estoque mínimo, não necessariamente a quantidade ideal de compra.

---

## 6. Cobertura e Rotatividade do Estoque

### 6.1 Conceito de cobertura

A cobertura de estoque estima por quantos meses o saldo atual seria suficiente, considerando a média mensal de unidades vendidas.

A fórmula aplicada foi:

**Cobertura de estoque (meses) = Estoque atual ÷ Média mensal de vendas**

A média mensal foi calculada utilizando o histórico de 36 meses.

### 6.2 Cobertura média por categoria

| Categoria | Cobertura média |
|---|---:|
| Acessórios | 2,76 meses |
| Filtros e Lubrificantes | 1,93 meses |
| Freios | 1,90 meses |
| Suspensão e Direção | 1,85 meses |
| Transmissão | 1,84 meses |
| Elétrica | 1,80 meses |
| Arrefecimento | 1,79 meses |
| Motor | 1,49 mês |

**Insight:** Acessórios apresenta a maior cobertura média, enquanto Motor apresenta a menor.

**Interpretação:** as diferenças indicam comportamentos distintos na relação entre estoque disponível e vendas históricas.

**Recomendações:**

- Investigar os produtos que elevam a cobertura média de Acessórios.
- Monitorar produtos com cobertura reduzida em categorias de maior demanda.
- Considerar prazos de reposição, variabilidade da demanda e importância dos produtos antes de definir níveis ideais.

Uma cobertura elevada não significa, isoladamente, estoque excessivo.

### 6.3 Produtos com cobertura elevada

Foram identificados **9 produtos com cobertura igual ou superior a seis meses**.

O valor total em estoque desses produtos corresponde a:

**R$ 32.233,01**

Esse montante representa aproximadamente **3,34%** do valor total em estoque.

Entre os exemplos identificados:

- **Tapete automotivo — Linha A:** cobertura de aproximadamente 15,30 meses.
- **Parafuso de roda — Linha B:** cobertura de aproximadamente 10,54 meses.
- **Aditivo para combustível — Linha A:** cobertura de aproximadamente 10,17 meses.
- **Volante do motor — Linha B:** cobertura de aproximadamente 7,04 meses.

**Insight:** existem produtos com cobertura relativamente elevada que merecem avaliação de compras e rotatividade.

**Interpretação:** a cobertura permite identificar a duração estimada do estoque, mas não representa diretamente o impacto financeiro de cada produto.

Por exemplo, o Tapete automotivo apresenta maior cobertura, enquanto o Volante do motor possui maior valor financeiro em estoque entre os nove produtos desse grupo.

**Recomendações:**

- Avaliar o histórico de demanda desses produtos.
- Revisar futuras quantidades de compra, quando apropriado.
- Investigar a possibilidade de redistribuição ou ações comerciais.
- Priorizar a análise de produtos que combinam cobertura elevada com maior valor financeiro.

Essas propostas exigem avaliação adicional de custos, demanda futura, prazos e políticas comerciais.

---

## 7. Principais Recomendações de Negócio

Com base nas análises realizadas, foram identificadas cinco frentes de atenção.

| Prioridade de análise | Evidência | Recomendação |
|---|---|---|
| Reposição | 6 produtos abaixo do mínimo | Avaliar reposição e prazos de fornecimento |
| Capital em estoque | R$ 32.233,01 em produtos com cobertura ≥ 6 meses | Revisar política de compras dos produtos identificados |
| Rentabilidade | Arrefecimento possui margem de 33,23% | Investigar custos, descontos e composição das vendas |
| Desempenho comercial | Transmissão lidera o faturamento | Monitorar disponibilidade e contribuição financeira |
| Planejamento | Novembro apresenta maior faturamento médio | Investigar sazonalidade e ajustar previsões de demanda |

Essas recomendações são propostas analíticas baseadas em dados sintéticos. Sua implementação em uma empresa real exigiria informações adicionais sobre operações, fornecedores, custos, concorrência e estratégias comerciais.

---

## 8. Ferramentas e Metodologia

### Tecnologias utilizadas

- **Python:** geração e validação dos dados sintéticos.
- **PostgreSQL:** armazenamento e organização das informações.
- **SQL:** consultas, agregações, rankings, funções de janela e análises comerciais e operacionais.
- **Power BI:** visualização e exploração interativa dos resultados.
- **DAX:** construção de indicadores e cálculos analíticos.
- **Git/GitHub:** organização, versionamento e documentação do projeto.

### Organização das análises

As consultas SQL estão distribuídas nos seguintes arquivos:

- `database/04_analises_comerciais.sql` — 16 análises comerciais.
- `database/05_analises_estoque.sql` — 9 análises de estoque.

Ao todo, foram organizadas **25 análises SQL**, complementadas pelas três páginas do dashboard.

### Validação

A consistência dos principais indicadores foi verificada por meio da comparação entre consultas SQL e medidas DAX.

Foram conferidos faturamento, lucro bruto, margem, quantidade de vendas, valores de estoque, produtos para reposição e indicadores de cobertura.

Foi identificada e corrigida uma divergência de arredondamento na view mensal de vendas. A versão final adota o arredondamento monetário por item antes da agregação, mantendo o faturamento e o lucro bruto consistentes entre as análises.

---

## 9. Limitações do Projeto

As conclusões devem ser interpretadas considerando as seguintes limitações:

1. **Dados sintéticos:** os registros foram gerados para fins educacionais e não representam operações reais.
2. **Período limitado:** as vendas abrangem três anos, restringindo conclusões sobre tendências de longo prazo.
3. **Cobertura estimada:** o cálculo utiliza média histórica de vendas e não representa previsão de demanda.
4. **Lucro bruto:** não inclui todas as despesas necessárias para calcular lucro líquido.
5. **Estoque calculado:** a posição de estoque reflete as movimentações presentes na base e não um saldo operacional em tempo real.
6. **Ausência de variáveis externas:** fatores macroeconômicos, concorrência, campanhas e outras condições de mercado não foram incorporados às análises.

---

## 10. Conclusão

O projeto AutoParts BI demonstrou a aplicação de técnicas de análise de dados para investigar o desempenho comercial e a gestão de estoque de uma empresa fictícia do setor de autopeças.

As análises permitiram identificar diferenças de rentabilidade entre categorias, crescimento moderado do faturamento, produtos que demandam acompanhamento de reposição e possíveis oportunidades de revisão do capital alocado em estoque.

A combinação de **Python, PostgreSQL, SQL, Power BI e DAX** permitiu desenvolver um fluxo analítico que parte da preparação e organização dos dados, passa pela construção de indicadores e termina na interpretação dos resultados.

Mais do que apresentar gráficos, o projeto busca demonstrar como dados estruturados podem apoiar a formulação de hipóteses, a identificação de oportunidades e a tomada de decisões fundamentadas.

---

**Nota:** este projeto utiliza exclusivamente dados sintéticos e possui finalidade educacional e de portfólio profissional.