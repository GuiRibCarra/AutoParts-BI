# AutoParts BI — Análise Comercial e Gestão de Estoque

**Projeto de Business Intelligence | Python • PostgreSQL • SQL • Power BI • DAX**

O **AutoParts BI** é um projeto de portfólio desenvolvido para simular um ambiente de análise de dados no setor de autopeças. Seu objetivo é transformar dados transacionais de vendas, compras e movimentações de estoque em indicadores gerenciais, visualizações interativas e recomendações de negócio.

A solução contempla a geração e validação de dados sintéticos com Python, armazenamento em PostgreSQL, análises com SQL, modelagem relacional e construção de dashboards no Power BI.

> **Aviso:** todos os dados utilizados são sintéticos e representam uma empresa fictícia. O projeto possui finalidade educacional e de demonstração profissional.

---

## 1. Objetivo do projeto

Desenvolver uma solução de Business Intelligence capaz de responder a perguntas como:

- Como o faturamento e o lucro bruto evoluíram ao longo do tempo?
- Quais categorias e produtos apresentam maior participação nas receitas?
- Quais produtos geram maior contribuição financeira?
- Existem diferenças relevantes de rentabilidade entre categorias?
- Quais produtos estão abaixo ou no limite do estoque mínimo?
- Quais itens apresentam cobertura elevada e podem representar oportunidades de revisão das compras?

Além de produzir indicadores, o projeto busca demonstrar a capacidade de interpretar resultados e propor recomendações fundamentadas nos dados.

## 2. Tecnologias utilizadas

| Tecnologia | Aplicação |
|---|---|
| **Python** | Geração, preparação e validação dos dados sintéticos |
| **PostgreSQL** | Armazenamento e organização do banco relacional |
| **SQL** | Consultas analíticas, views, agregações e validações |
| **DBeaver** | Administração do banco e execução das consultas |
| **Power BI Desktop** | Modelagem e desenvolvimento de dashboards interativos |
| **DAX** | Criação de indicadores e medidas de negócio |
| **Git e GitHub** | Versionamento, documentação e apresentação do projeto |

### Técnicas aplicadas

- Modelagem dimensional com tabelas de fatos e dimensões.
- Relacionamentos entre tabelas e propagação de filtros.
- Consultas SQL com `JOIN`, `GROUP BY`, `CTE` e funções de janela.
- Análises de faturamento, lucro bruto, margem e ticket médio.
- Rankings de produtos e categorias.
- Análises temporais e crescimento anual.
- Cálculo de cobertura de estoque e identificação de produtos para reposição.
- Criação de medidas DAX e interatividade entre visuais.
- Validação cruzada entre PostgreSQL e Power BI.

---

## 3. Base de dados

A base contém registros sintéticos referentes ao período de **1º de janeiro de 2023 a 31 de dezembro de 2025**.

### Composição

| Tabela | Quantidade de registros |
|---|---:|
| `dim_categoria` | 8 |
| `dim_fornecedor` | 15 |
| `dim_produto` | 200 |
| `dim_cliente` | 500 |
| `dim_data` | 1.096 |
| `fato_vendas` | 41.701 |
| `fato_compras` | 7.069 |
| `fato_movimentacao_estoque` | 49.060 |

A tabela `fato_vendas` possui granularidade por item de venda. Portanto, seus 41.701 registros representam itens comercializados, não pedidos distintos.

O histórico contém **14.183 vendas distintas**.

### Organização dos dados

O modelo utiliza tabelas dimensionais para representar produtos, categorias, fornecedores, clientes e datas.

As tabelas de fatos armazenam os eventos transacionais de vendas, compras e movimentações de estoque.

As views SQL complementam essa estrutura:

- `vw_vendas_detalhadas`: faturamento, custos e lucro bruto por item.
- `vw_vendas_mensais`: agregações mensais de vendas, faturamento e lucro.
- `vw_estoque_atual`: saldo, situação e valor de estoque por produto.

A view mensal utiliza os valores monetários arredondados por item, garantindo consistência com os cálculos detalhados e os indicadores do Power BI.

---

## 4. Indicadores principais

Os seguintes indicadores foram validados por meio de consultas SQL e medidas DAX.

| Indicador | Resultado |
|---|---:|
| Faturamento líquido total | R$ 49.665.545,26 |
| Lucro bruto total | R$ 17.981.144,10 |
| Margem bruta | 36,20% |
| Vendas realizadas | 14.183 |
| Ticket médio | R$ 3.501,77 |
| Produtos cadastrados | 200 |
| Unidades em estoque | 4.317 |
| Valor total em estoque | R$ 966.345,78 |
| Produtos para reposição | 13 |
| Produtos com cobertura ≥ 6 meses | 9 |

**Observação:** o lucro bruto considera o faturamento líquido menos o custo dos produtos vendidos. Não representa o lucro líquido da empresa simulada.

---

## 5. Dashboards Power BI

O relatório foi organizado em três páginas, cada uma com um objetivo analítico específico.

### Página 1 — Visão Geral

![Dashboard Visão Geral](images/Vis%C3%A3o%20Geral.png)

Apresenta uma visão consolidada do desempenho comercial e da situação do estoque.

**Principais funcionalidades:**

- Indicadores de faturamento, quantidade de vendas, ticket médio e lucro bruto.
- Evolução mensal do faturamento entre 2023 e 2025.
- Comparação do faturamento por categoria.
- Monitoramento dos produtos classificados para reposição.
- Visualização do valor total em estoque.
- Interatividade entre o gráfico de categorias e os indicadores comerciais.

### Página 2 — Análise Comercial

![Dashboard Análise Comercial](images/Analise%20Comercial.png)

Permite investigar o desempenho de produtos e categorias, com foco na geração de receita e rentabilidade.

**Principais funcionalidades:**

- Segmentação por ano e categoria.
- Indicadores de faturamento, lucro bruto e margem bruta.
- Ranking dos dez produtos com maior faturamento.
- Ranking dos dez produtos com maior lucro bruto.
- Comparação da margem bruta por categoria.
- Comparação do lucro bruto por categoria.

### Página 3 — Análise de Estoque

![Dashboard Análise de Estoque](images/Analise%20de%20Estoque.png)

Concentra os indicadores operacionais de estoque, com foco em reposição, cobertura e capital investido.

**Principais funcionalidades:**

- Segmentação por categoria e situação do estoque.
- Valor total e quantidade de unidades em estoque.
- Quantidade de produtos classificados para reposição.
- Identificação de produtos com cobertura igual ou superior a seis meses.
- Valor em estoque por categoria.
- Cobertura média de estoque por categoria.
- Tabela detalhada de produtos para reposição.
- Formatação condicional para destacar déficits de estoque.

**Arquivo Power BI:** [AutoParts_BI.pbix](reports/AutoParts_BI.pbix)

O arquivo `.pbix` permite explorar o relatório no Power BI Desktop. A atualização dos dados por conexão direta requer uma instância PostgreSQL configurada e acessível.

---

## 6. Principais insights de negócio

### 6.1 Crescimento do faturamento

| Ano | Faturamento líquido |
|---|---:|
| 2023 | R$ 16.341.902,75 |
| 2024 | R$ 16.547.959,47 |
| 2025 | R$ 16.775.683,04 |

O faturamento apresentou crescimento de aproximadamente **1,26% em 2024** e **1,38% em 2025**.

**Interpretação:** os resultados indicam crescimento contínuo, embora moderado, ao longo dos três anos.

### 6.2 Desempenho das categorias

**Transmissão** apresentou o maior faturamento, aproximadamente R$ 13,17 milhões.

**Motor** apresentou a maior margem bruta percentual, de 39,97%.

**Arrefecimento**, apesar de seu faturamento relevante, apresentou a menor margem bruta entre as categorias, de 33,23%.

**Possível oportunidade:** investigar custos, descontos e composição das vendas nas categorias que apresentam menor margem, sem presumir que a rentabilidade menor decorra necessariamente de problemas de precificação.

### 6.3 Indícios de sazonalidade

Novembro apresentou o maior faturamento médio entre os meses do calendário, enquanto janeiro registrou a menor média.

**Possível oportunidade:** investigar a influência desses períodos sobre a demanda e considerar o padrão observado no planejamento comercial e de estoque.

O histórico de três anos permite identificar indícios de sazonalidade, mas não comprova suas causas.

### 6.4 Produtos para reposição

Foram identificados **13 produtos classificados como `repor`**, representando 6,50% dos produtos cadastrados.

Desses:

- 6 estão abaixo do estoque mínimo.
- 7 estão exatamente no estoque mínimo.
- O déficit acumulado é de 9 unidades.

**Possível oportunidade:** priorizar a avaliação dos itens abaixo do mínimo, considerando a demanda histórica, os prazos de fornecimento e as políticas de compras.

### 6.5 Produtos com cobertura elevada

Foram identificados **9 produtos com cobertura estimada de pelo menos seis meses**, representando R$ 32.233,01 em valor de estoque.

**Possível oportunidade:** revisar as políticas de compra desses itens, especialmente aqueles que apresentam simultaneamente cobertura elevada e maior valor financeiro.

Cobertura elevada não significa necessariamente excesso de estoque; a análise precisa considerar outros fatores operacionais.

Para conferir os resultados, interpretações e recomendações detalhadas, acesse:

**[Insights e Recomendações de Negócio](docs/INSIGHTS_NEGOCIO.md)**

---

## 7. Estrutura do repositório

```text
autoparts_bi/
├── data/
│   ├── processed/
│   ├── raw/
│   └── README.md
├── database/
│   ├── 01_schema_postgresql.sql
│   ├── 02_views.sql
│   ├── 03_validacao.sql
│   ├── 04_analises_comerciais.sql
│   └── 05_analises_estoque.sql
├── docs/
│   ├── dicionario_dados.md
│   ├── metricas_negocio.md
│   └── INSIGHTS_NEGOCIO.md
├── images/
│   ├── Visão Geral.png
│   ├── Analise Comercial.png
│   └── Analise de Estoque.png
├── reports/
│   └── AutoParts_BI.pbix
├── src/
│   ├── generate_data.py
│   └── validate_data.py
├── .gitignore
├── main.py
├── README.md
└── requirements.txt
```

A pasta `.venv/`, quando utilizada, contém o ambiente virtual local e não deve ser versionada.

---

## 8. Como executar o projeto

### Pré-requisitos

Para reproduzir o ambiente, são recomendados:

- Python 3.10 ou superior.
- PostgreSQL.
- DBeaver ou outro cliente SQL compatível.
- Power BI Desktop.
- Git, caso deseje clonar ou versionar o repositório.

### Passo 1 — Preparar o ambiente Python

Na raiz do projeto, crie um ambiente virtual:

```bash
python -m venv .venv
```

Ative o ambiente no Windows:

```powershell
.\.venv\Scripts\Activate.ps1
```

Instale as dependências:

```bash
python -m pip install -r requirements.txt
```

### Passo 2 — Gerar ou validar os dados

Para regenerar os arquivos CSV sintéticos:

```bash
python src/generate_data.py
```

Para executar a validação dos dados:

```bash
python src/validate_data.py
```

O projeto também disponibiliza `main.py` para uma análise inicial:

```bash
python main.py
```

### Passo 3 — Preparar o PostgreSQL

1. Crie um banco de dados chamado `autoparts`.
2. Execute `database/01_schema_postgresql.sql`.
3. Importe os CSVs de `data/processed/` para as tabelas correspondentes no schema `autoparts_bi`.
4. Importe primeiro as dimensões e depois as tabelas de fatos.
5. Execute `database/02_views.sql`.
6. Execute `database/03_validacao.sql`.

Os arquivos CSV utilizam cabeçalho, codificação UTF-8, vírgula como delimitador e ponto como separador decimal.

### Passo 4 — Executar as análises SQL

Os arquivos de análise estão disponíveis em:

- `database/04_analises_comerciais.sql`
- `database/05_analises_estoque.sql`

Foram organizadas **25 análises SQL**, abrangendo desempenho comercial, crescimento, margens, estoque, cobertura e reposição.

### Passo 5 — Abrir o Power BI

1. Abra `reports/AutoParts_BI.pbix` no Power BI Desktop.
2. Explore as três páginas do relatório.
3. Utilize os filtros para investigar o desempenho por período e categoria.

Para atualizar os dados a partir do PostgreSQL, será necessário configurar a conexão conforme o ambiente local.

As medidas DAX e os relacionamentos já estão definidos no arquivo do relatório.

---

## 9. Validação e qualidade dos dados

O projeto inclui verificações de integridade referencial, volumes de registros, indicadores comerciais e saldos de estoque.

Os resultados principais foram comparados entre o PostgreSQL e o Power BI.

Durante a validação, foi identificada uma divergência decorrente da diferença entre arredondar valores monetários antes ou depois de agregá-los.

A view mensal foi ajustada para utilizar os valores arredondados por item, preservando a consistência com a view detalhada e com as medidas de faturamento do Power BI.

Após a correção, o faturamento líquido total foi validado em **R$ 49.665.545,26**, e o lucro bruto total em **R$ 17.981.144,10**.

---

## 10. Documentação complementar

| Documento | Conteúdo |
|---|---|
| [Dicionário de Dados](docs/dicionario_dados.md) | Descrição das tabelas, campos e estrutura da base |
| [Métricas de Negócio](docs/metricas_negocio.md) | Definição dos indicadores utilizados |
| [Insights de Negócio](docs/INSIGHTS_NEGOCIO.md) | Descobertas analíticas, interpretações e recomendações |
| [Análises Comerciais](database/04_analises_comerciais.sql) | Consultas SQL de desempenho comercial |
| [Análises de Estoque](database/05_analises_estoque.sql) | Consultas SQL de estoque e cobertura |

---

## 11. Limitações do projeto

Este projeto possui algumas limitações importantes:

- Os dados são sintéticos e não representam uma empresa real.
- O histórico de vendas contempla apenas três anos.
- O lucro bruto não considera todas as despesas necessárias para o cálculo do lucro líquido.
- A cobertura de estoque utiliza médias históricas e não constitui uma previsão estatística de demanda.
- Não foram modelados todos os aspectos de uma operação comercial real, como devoluções, cancelamentos, tributação detalhada e múltiplas filiais.
- A situação do estoque representa os dados presentes na base, não um sistema de monitoramento em tempo real.

Essas limitações devem ser consideradas na interpretação dos indicadores e das recomendações.

---

## 12. Possíveis evoluções

Entre as melhorias que podem ser exploradas futuramente estão:

- Desenvolvimento de modelos de previsão de demanda utilizando Python.
- Segmentação de produtos por critérios ABC e XYZ.
- Simulação de políticas de reposição e estoque de segurança.
- Automatização da atualização dos dados.
- Análise mais detalhada de fornecedores e prazos de entrega.
- Ampliação dos indicadores comerciais e operacionais.

---

## 13. Conclusão

O **AutoParts BI** demonstra um fluxo de trabalho de análise de dados que abrange preparação, validação, armazenamento, modelagem, exploração e visualização de informações.

A solução integra Python, PostgreSQL, SQL, Power BI e DAX para transformar dados sintéticos de vendas e estoque em indicadores gerenciais e hipóteses de melhoria operacional.

O principal objetivo do projeto é demonstrar competências técnicas e analíticas relevantes para atividades de **Análise de Dados e Business Intelligence**, com ênfase na consistência dos cálculos, na interpretação dos resultados e na comunicação clara de informações para apoiar decisões de negócio.

---

**Projeto desenvolvido para fins educacionais e de portfólio profissional. Todos os dados são fictícios.**