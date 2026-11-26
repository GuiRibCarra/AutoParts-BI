"""Ponto de entrada simples para explorar o conjunto de dados no PyCharm."""
from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parent
DATA = ROOT / "data" / "processed"


def main() -> None:
    sales = pd.read_csv(DATA / "fato_vendas.csv", encoding="utf-8-sig", parse_dates=["data_venda"])
    products = pd.read_csv(DATA / "dim_produto.csv", encoding="utf-8-sig")
    categories = pd.read_csv(DATA / "dim_categoria.csv", encoding="utf-8-sig")

    sales["faturamento_liquido"] = (
        sales["quantidade"] * sales["preco_unitario"] * (1 - sales["desconto_percentual"])
    )
    summary = (
        sales.merge(products[["id_produto", "nome_produto", "id_categoria"]], on="id_produto")
        .merge(categories, on="id_categoria")
        .groupby("categoria", as_index=False)["faturamento_liquido"].sum()
        .sort_values("faturamento_liquido", ascending=False)
    )

    print("Faturamento líquido por categoria (base sintética):")
    print(summary.to_string(index=False, formatters={"faturamento_liquido": "R$ {:,.2f}".format}))


if __name__ == "__main__":
    main()
