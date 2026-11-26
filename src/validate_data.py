"""Valida integridade básica dos CSVs do AutoParts BI. Requer pandas."""
from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data" / "processed"

FILES = [
    "dim_categoria.csv", "dim_fornecedor.csv", "dim_produto.csv", "dim_cliente.csv",
    "dim_data.csv", "fato_vendas.csv", "fato_compras.csv", "fato_movimentacao_estoque.csv",
]


def read(name: str) -> pd.DataFrame:
    path = DATA / name
    if not path.exists():
        raise FileNotFoundError(f"Arquivo não encontrado: {path}. Execute python src/generate_data.py")
    return pd.read_csv(path, encoding="utf-8-sig")


def main() -> None:
    tables = {name.removesuffix(".csv"): read(name) for name in FILES}
    products = tables["dim_produto"]
    categories = tables["dim_categoria"]
    suppliers = tables["dim_fornecedor"]
    customers = tables["dim_cliente"]
    sales = tables["fato_vendas"]
    purchases = tables["fato_compras"]
    movements = tables["fato_movimentacao_estoque"]

    errors = []
    checks = []

    def check(label: str, condition: bool, detail: str = "") -> None:
        checks.append((label, condition, detail))
        if not condition:
            errors.append(label + (f" — {detail}" if detail else ""))

    check("IDs de produtos únicos", products["id_produto"].is_unique)
    check("IDs de clientes únicos", customers["id_cliente"].is_unique)
    check("IDs de categorias únicos", categories["id_categoria"].is_unique)
    check("IDs de fornecedores únicos", suppliers["id_fornecedor"].is_unique)
    check("FK de categoria em produtos", products["id_categoria"].isin(categories["id_categoria"]).all())
    check("FK de fornecedor em produtos", products["id_fornecedor"].isin(suppliers["id_fornecedor"]).all())
    check("FK de produto em vendas", sales["id_produto"].isin(products["id_produto"]).all())
    check("FK de cliente em vendas", sales["id_cliente"].isin(customers["id_cliente"]).all())
    check("FK de produto em compras", purchases["id_produto"].isin(products["id_produto"]).all())
    check("FK de fornecedor em compras", purchases["id_fornecedor"].isin(suppliers["id_fornecedor"]).all())
    check("FK de produto em movimentações", movements["id_produto"].isin(products["id_produto"]).all())
    check("Quantidades de venda positivas", (sales["quantidade"] > 0).all())
    check("Quantidades de compra positivas", (purchases["quantidade"] > 0).all())

    stock = movements.groupby("id_produto")["quantidade_assinada"].sum()
    check("Estoque final não negativo", (stock >= 0).all(), f"menor saldo: {stock.min()}")
    movements_chronological = movements.sort_values(["data_movimento", "id_movimentacao"]).copy()
    movements_chronological["saldo_corrente"] = movements_chronological.groupby("id_produto")["quantidade_assinada"].cumsum()
    check("Estoque nunca fica negativo no histórico", (movements_chronological["saldo_corrente"] >= 0).all(), f"menor saldo observado: {movements_chronological['saldo_corrente'].min()}")
    sales_out = movements.loc[movements["tipo_movimento"] == "saida_venda", "quantidade_assinada"].sum()
    check("Saídas de estoque conciliam com vendas", -sales_out == sales["quantidade"].sum(), f"saídas: {-sales_out}; unidades vendidas: {sales['quantidade'].sum()}")
    purchase_in = movements.loc[movements["tipo_movimento"] == "entrada_compra", "quantidade_assinada"].sum()
    check("Entradas de estoque conciliam com compras", purchase_in == purchases["quantidade"].sum(), f"entradas: {purchase_in}; unidades compradas: {purchases['quantidade'].sum()}")
    check("Datas de venda dentro do histórico", sales["data_venda"].between("2023-01-01", "2025-12-31").all())

    print("VALIDAÇÃO DA BASE AUTOPARTS BI")
    print("=" * 42)
    for label, passed, detail in checks:
        status = "OK" if passed else "FALHOU"
        suffix = f" ({detail})" if detail else ""
        print(f"[{status}] {label}{suffix}")
    print("\nResumo:")
    for name, frame in tables.items():
        print(f"- {name}: {len(frame):,} linhas".replace(",", "."))

    if errors:
        raise SystemExit("\nForam encontrados problemas:\n- " + "\n- ".join(errors))
    print("\nTudo certo: as verificações básicas passaram.")


if __name__ == "__main__":
    main()
