"""Gera uma base sintética e reproduzível para o projeto AutoParts BI.

Os dados são totalmente fictícios e servem apenas para estudo/portfólio.
Execute na raiz do projeto: python src/generate_data.py
"""

from __future__ import annotations

import csv
import math
import random
from collections import defaultdict
from datetime import date, timedelta
from pathlib import Path
from typing import Iterable

ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT / "data" / "processed"
SEED = 20261113
START_YEAR = 2023
END_YEAR = 2025

CATEGORIES = [
    (1, "Motor"),
    (2, "Freios"),
    (3, "Suspensão e Direção"),
    (4, "Elétrica"),
    (5, "Transmissão"),
    (6, "Filtros e Lubrificantes"),
    (7, "Arrefecimento"),
    (8, "Acessórios"),
]

PRODUCT_TEMPLATES = {
    "Motor": ["Junta do cabeçote", "Bomba de óleo", "Correia dentada", "Tensor da correia", "Pistão", "Jogo de anéis", "Bronzina", "Válvula de admissão", "Válvula de escape", "Coxim do motor", "Retentor do virabrequim", "Bomba de combustível", "Coletor de admissão", "Sensor de rotação", "Junta do cárter", "Tampa de válvulas", "Filtro de respiro", "Polia do virabrequim", "Tucho hidráulico", "Jogo de juntas", "Cabeçote", "Radiador de óleo", "Corrente de comando", "Guia de válvula", "Vareta de óleo"],
    "Freios": ["Pastilha de freio", "Disco de freio", "Tambor de freio", "Lona de freio", "Cilindro de roda", "Cilindro mestre", "Servo-freio", "Fluido de freio", "Flexível de freio", "Pinça de freio", "Reparo de pinça", "Sensor ABS", "Cubo de roda", "Válvula equalizadora", "Interruptor do pedal", "Sapatas de freio", "Parafuso de roda", "Mola de retorno", "Kit de freio", "Tubo de freio", "Reservatório de fluido", "Cabo de freio", "Anel ABS", "Suporte de pinça", "Guia de pinça"],
    "Suspensão e Direção": ["Amortecedor dianteiro", "Amortecedor traseiro", "Bandeja de suspensão", "Pivô de suspensão", "Bieleta", "Bucha de bandeja", "Terminal de direção", "Axial de direção", "Caixa de direção", "Mola helicoidal", "Coxim do amortecedor", "Rolamento do coxim", "Barra estabilizadora", "Kit de batente", "Coifa da homocinética", "Junta homocinética", "Rolamento de roda", "Braço oscilante", "Bucha da barra", "Terminal axial", "Bomba de direção", "Reservatório de direção", "Articulação da direção", "Batente de suspensão", "Kit de suspensão"],
    "Elétrica": ["Bateria automotiva", "Alternador", "Motor de partida", "Vela de ignição", "Bobina de ignição", "Cabo de vela", "Farol dianteiro", "Lanterna traseira", "Lâmpada automotiva", "Fusível", "Relé auxiliar", "Sensor de temperatura", "Sensor de oxigênio", "Chicote elétrico", "Interruptor de luz", "Módulo de ignição", "Regulador de voltagem", "Motor do limpador", "Palheta do limpador", "Sensor de estacionamento", "Buzina", "Comutador de partida", "Conector elétrico", "Fita isolante", "Fusível principal"],
    "Transmissão": ["Kit de embreagem", "Disco de embreagem", "Platô de embreagem", "Rolamento de embreagem", "Cilindro auxiliar", "Cilindro mestre de embreagem", "Cabo de embreagem", "Óleo de câmbio", "Coxim do câmbio", "Trizeta", "Tulipa", "Semi-eixo", "Retentor do câmbio", "Engrenagem", "Garfo seletor", "Junta do câmbio", "Volante do motor", "Conversor de torque", "Sensor de velocidade", "Coifa do câmbio", "Cruzeta", "Flange do cardã", "Rolamento do cardã", "Cabo seletor", "Kit de reparo do câmbio"],
    "Filtros e Lubrificantes": ["Filtro de óleo", "Filtro de ar", "Filtro de combustível", "Filtro de cabine", "Óleo de motor 1L", "Óleo de motor 4L", "Óleo sintético 1L", "Óleo sintético 4L", "Aditivo para radiador", "Fluido hidráulico", "Graxa para rolamento", "Desengripante", "Limpa-contato", "Filtro esportivo", "Elemento filtrante", "Aditivo para combustível", "Fluido de transmissão", "Óleo de direção", "Limpa-bico", "Descarbonizante", "Filtro secador", "Filtro separador", "Óleo para diferencial", "Graxa de lítio", "Fluido de arrefecimento"],
    "Arrefecimento": ["Radiador", "Bomba d'água", "Válvula termostática", "Ventoinha", "Eletroventilador", "Reservatório de expansão", "Tampa do radiador", "Mangueira superior", "Mangueira inferior", "Sensor de temperatura", "Carcaça da válvula", "Defletor do radiador", "Aditivo concentrado", "Interruptor térmico", "Radiador do ar quente", "Mangueira do ar quente", "Abraçadeira", "Polia da bomba d'água", "Correia do ventilador", "Tubo de água", "Junta da bomba d'água", "Conector de mangueira", "Flange de água", "Trocador de calor", "Kit de arrefecimento"],
    "Acessórios": ["Tapete automotivo", "Capa para volante", "Câmera de ré", "Sensor de estacionamento", "Suporte para celular", "Carregador veicular", "Calha de chuva", "Friso lateral", "Protetor de cárter", "Engate para reboque", "Capa para banco", "Organizador de porta-malas", "Triângulo de segurança", "Macaco hidráulico", "Chave de roda", "Cabo auxiliar", "Cabo de bateria", "Extintor veicular", "Aromatizante", "Cera automotiva", "Limpador de para-brisa", "Capa automotiva", "Lâmpada LED", "Moldura de painel", "Alarme automotivo"],
}

SUPPLIER_NAMES = [
    "Distribuidora Horizonte", "Autopeças Vale Sul", "Comercial Estrada", "Peças Brasil Centro", "Atacado Via Norte",
    "Distribuidora Rota 10", "Peças União", "Comercial Motor Forte", "Auto Supply Paulista", "Atacado Rodovia",
    "Distribuidora Planalto", "Peças e Cia", "Comercial Bom Caminho", "Auto Center Atacadista", "Distribuidora Pioneira",
]

CITIES_STATES = [
    ("Presidente Prudente", "SP"), ("São Paulo", "SP"), ("Campinas", "SP"), ("Ribeirão Preto", "SP"),
    ("Londrina", "PR"), ("Maringá", "PR"), ("Curitiba", "PR"), ("Campo Grande", "MS"),
    ("Dourados", "MS"), ("Uberlândia", "MG"), ("Belo Horizonte", "MG"), ("Goiânia", "GO"),
]

MONTH_SEASONALITY = {
    1: 0.88, 2: 0.94, 3: 1.00, 4: 0.98, 5: 1.02, 6: 1.04,
    7: 1.07, 8: 1.03, 9: 1.00, 10: 1.06, 11: 1.10, 12: 0.93,
}


def write_csv(filename: str, rows: Iterable[dict], fieldnames: list[str]) -> None:
    OUTPUT.mkdir(parents=True, exist_ok=True)
    with (OUTPUT / filename).open("w", newline="", encoding="utf-8-sig") as file:
        writer = csv.DictWriter(file, fieldnames=fieldnames, delimiter=",")
        writer.writeheader()
        writer.writerows(rows)


def money(value: float) -> str:
    return f"{value:.2f}"


def poisson(rng: random.Random, lam: float) -> int:
    """Amostragem simples de Poisson, sem dependência externa."""
    if lam <= 0:
        return 0
    if lam > 30:
        return max(0, int(round(rng.gauss(lam, math.sqrt(lam)))))
    limit = math.exp(-lam)
    product = 1.0
    count = 0
    while product > limit:
        count += 1
        product *= rng.random()
    return count - 1


def month_range(year: int, month: int) -> tuple[date, date]:
    first = date(year, month, 1)
    if month == 12:
        next_month = date(year + 1, 1, 1)
    else:
        next_month = date(year, month + 1, 1)
    return first, next_month - timedelta(days=1)


def generate_dimensions(rng: random.Random):
    categories = [{"id_categoria": cid, "categoria": name} for cid, name in CATEGORIES]
    suppliers = []
    for i, name in enumerate(SUPPLIER_NAMES, start=1):
        city, state = CITIES_STATES[(i - 1) % len(CITIES_STATES)]
        suppliers.append({
            "id_fornecedor": i,
            "nome_fornecedor": name,
            "cidade": city,
            "uf": state,
            "prazo_medio_entrega_dias": rng.randint(3, 14),
        })

    products = []
    demand_profile = {}
    product_id = 1
    for category_id, category_name in CATEGORIES:
        templates = PRODUCT_TEMPLATES[category_name]
        for idx, template in enumerate(templates):
            # As variações são fictícias e evitam nomes repetidos.
            suffix = ["Linha A", "Linha B", "Linha C", "Linha Premium", "Linha Econômica"][idx % 5]
            name = f"{template} - {suffix}"
            supplier_id = rng.randint(1, len(suppliers))
            price_ranges = {
                "Motor": (35, 950), "Freios": (18, 620), "Suspensão e Direção": (25, 780),
                "Elétrica": (12, 850), "Transmissão": (25, 1200), "Filtros e Lubrificantes": (9, 220),
                "Arrefecimento": (15, 680), "Acessórios": (8, 500),
            }
            low, high = price_ranges[category_name]
            sale_price = round(rng.uniform(low, high), 2)
            cost = round(sale_price * rng.uniform(0.48, 0.72), 2)
            min_stock = rng.randint(3, 15)
            lead_days = rng.randint(3, 14)
            profile_roll = rng.random()
            if profile_roll < 0.25:
                profile = "alta"
                base_monthly = rng.uniform(20, 58)
            elif profile_roll < 0.75:
                profile = "media"
                base_monthly = rng.uniform(6, 23)
            else:
                profile = "baixa"
                base_monthly = rng.uniform(0.8, 8)

            products.append({
                "id_produto": product_id,
                "sku": f"AP-{product_id:04d}",
                "nome_produto": name,
                "id_categoria": category_id,
                "id_fornecedor": supplier_id,
                "preco_venda_atual": money(sale_price),
                "custo_unitario_atual": money(cost),
                "estoque_minimo": min_stock,
                "prazo_reposicao_dias": lead_days,
                "ativo": True,
            })
            demand_profile[product_id] = {
                "profile": profile,
                "base_monthly": base_monthly,
                "sale_price": sale_price,
                "unit_cost": cost,
                "min_stock": min_stock,
                "lead_days": lead_days,
            }
            product_id += 1

    customers = []
    for customer_id in range(1, 501):
        city, state = rng.choice(CITIES_STATES)
        customers.append({
            "id_cliente": customer_id,
            "codigo_cliente": f"CLI-{customer_id:04d}",
            "tipo_cliente": "empresa" if rng.random() < 0.18 else "pessoa_fisica",
            "cidade": city,
            "uf": state,
            "segmento": rng.choice(["varejo", "oficina", "frota", "consumidor_final"]),
        })
    return categories, suppliers, products, customers, demand_profile


def generate_calendar() -> list[dict]:
    rows = []
    current = date(START_YEAR, 1, 1)
    end = date(END_YEAR, 12, 31)
    month_names = ["Janeiro", "Fevereiro", "Março", "Abril", "Maio", "Junho", "Julho", "Agosto", "Setembro", "Outubro", "Novembro", "Dezembro"]
    weekdays = ["segunda-feira", "terça-feira", "quarta-feira", "quinta-feira", "sexta-feira", "sábado", "domingo"]
    while current <= end:
        rows.append({
            "data": current.isoformat(),
            "ano": current.year,
            "mes_numero": current.month,
            "mes_nome": month_names[current.month - 1],
            "trimestre": (current.month - 1) // 3 + 1,
            "dia": current.day,
            "dia_semana": weekdays[current.weekday()],
            "fim_de_semana": current.weekday() >= 5,
        })
        current += timedelta(days=1)
    return rows


def split_quantity(rng: random.Random, quantity: int) -> list[int]:
    chunks = []
    remaining = quantity
    while remaining > 0:
        chunk = min(remaining, rng.randint(1, 6))
        chunks.append(chunk)
        remaining -= chunk
    return chunks


def generate_facts(rng, products, customers, demand_profile):
    sales = []
    purchases = []
    movements = []
    product_stock = {}
    movement_id = 1
    purchase_line_id = 1
    sales_line_id = 1
    sale_sequence = 1

    # Estoque de abertura em 31/12/2022.
    opening_date = date(2022, 12, 31)
    for product in products:
        pid = product["id_produto"]
        profile = demand_profile[pid]
        opening_qty = max(profile["min_stock"], math.ceil(profile["base_monthly"] * rng.uniform(0.8, 1.5)) + rng.randint(0, 6))
        product_stock[pid] = opening_qty
        movements.append({
            "id_movimentacao": movement_id,
            "data_movimento": opening_date.isoformat(),
            "id_produto": pid,
            "tipo_movimento": "estoque_inicial",
            "quantidade_assinada": opening_qty,
            "referencia_id": "ABERTURA-2023",
            "custo_unitario": money(profile["unit_cost"]),
            "observacao": "Saldo inicial fictício para início do histórico",
        })
        movement_id += 1

    for year in range(START_YEAR, END_YEAR + 1):
        for month in range(1, 13):
            first_day, last_day = month_range(year, month)
            month_key = f"{year}-{month:02d}"
            monthly_expected = {}
            monthly_demand = {}
            for product in products:
                pid = product["id_produto"]
                profile = demand_profile[pid]
                elapsed = (year - START_YEAR) * 12 + month - 1
                trend = 1.0 + (elapsed / 35.0) * rng.uniform(-0.04, 0.10)
                expected = profile["base_monthly"] * MONTH_SEASONALITY[month] * trend
                monthly_expected[pid] = expected
                monthly_demand[pid] = poisson(rng, expected)

            # Reposição planejada no primeiro dia do mês, com estoque de segurança.
            purchase_groups = defaultdict(list)
            for product in products:
                pid = product["id_produto"]
                profile = demand_profile[pid]
                target_stock = math.ceil(monthly_expected[pid] * 1.65 + profile["min_stock"])
                needed = max(0, target_stock - product_stock[pid])
                if needed > 0:
                    purchase_groups[product["id_fornecedor"]].append((product, needed))

            received_date = first_day
            for supplier_id, items in purchase_groups.items():
                purchase_id = f"CMP-{year}{month:02d}-FOR{supplier_id:03d}"
                max_lead = max(demand_profile[item[0]["id_produto"]]["lead_days"] for item in items)
                ordered_date = received_date - timedelta(days=max_lead)
                for product, qty in items:
                    pid = product["id_produto"]
                    profile = demand_profile[pid]
                    received_cost = round(profile["unit_cost"] * rng.uniform(0.97, 1.04), 2)
                    purchases.append({
                        "id_item_compra": purchase_line_id,
                        "id_compra": purchase_id,
                        "data_pedido": ordered_date.isoformat(),
                        "data_recebimento": received_date.isoformat(),
                        "id_fornecedor": supplier_id,
                        "id_produto": pid,
                        "quantidade": qty,
                        "custo_unitario": money(received_cost),
                    })
                    movements.append({
                        "id_movimentacao": movement_id,
                        "data_movimento": received_date.isoformat(),
                        "id_produto": pid,
                        "tipo_movimento": "entrada_compra",
                        "quantidade_assinada": qty,
                        "referencia_id": purchase_id,
                        "custo_unitario": money(received_cost),
                        "observacao": "Recebimento de compra fictícia",
                    })
                    product_stock[pid] += qty
                    movement_id += 1
                    purchase_line_id += 1

            # Gera linhas de venda a partir da demanda mensal, distribuídas em pedidos.
            monthly_line_chunks = []
            for product in products:
                pid = product["id_produto"]
                qty_sold = min(monthly_demand[pid], product_stock[pid])
                product_stock[pid] -= qty_sold
                if qty_sold <= 0:
                    continue
                for chunk_qty in split_quantity(rng, qty_sold):
                    monthly_line_chunks.append({"id_produto": pid, "quantidade": chunk_qty})

            rng.shuffle(monthly_line_chunks)
            number_of_orders = max(35, math.ceil(len(monthly_line_chunks) / 2.8))
            order_ids = [f"VND-{year}{month:02d}-{i:05d}" for i in range(1, number_of_orders + 1)]
            # Distribui os itens entre pedidos, agrupando linhas repetidas do mesmo produto.
            grouped_orders = defaultdict(lambda: defaultdict(int))
            for line in monthly_line_chunks:
                order_id = rng.choice(order_ids)
                grouped_orders[order_id][line["id_produto"]] += line["quantidade"]

            for order_id, product_quantities in grouped_orders.items():
                customer_id = rng.randint(1, len(customers))
                sale_day = rng.randint(2, max(2, last_day.day))
                sale_date = date(year, month, sale_day)
                for pid, qty in product_quantities.items():
                    profile = demand_profile[pid]
                    discount = rng.choices([0.0, 0.03, 0.05, 0.08, 0.10, 0.15], weights=[45, 10, 20, 12, 10, 3])[0]
                    unit_price = profile["sale_price"]
                    unit_cost = profile["unit_cost"]
                    sales.append({
                        "id_item_venda": sales_line_id,
                        "id_venda": order_id,
                        "data_venda": sale_date.isoformat(),
                        "id_cliente": customer_id,
                        "id_produto": pid,
                        "quantidade": qty,
                        "preco_unitario": money(unit_price),
                        "desconto_percentual": f"{discount:.4f}",
                        "custo_unitario": money(unit_cost),
                    })
                    movements.append({
                        "id_movimentacao": movement_id,
                        "data_movimento": sale_date.isoformat(),
                        "id_produto": pid,
                        "tipo_movimento": "saida_venda",
                        "quantidade_assinada": -qty,
                        "referencia_id": order_id,
                        "custo_unitario": money(unit_cost),
                        "observacao": "Saída referente a venda concluída",
                    })
                    sales_line_id += 1
                    movement_id += 1
                sale_sequence += 1

    # Ajustes positivos/negativos pequenos para representar inventários e acertos físicos.
    # O saldo nunca fica negativo: ajustes negativos são limitados ao saldo disponível.
    stock_check = defaultdict(int)
    for row in sorted(movements, key=lambda x: (x["data_movimento"], 0 if x["tipo_movimento"] == "estoque_inicial" else 1)):
        stock_check[row["id_produto"]] += int(row["quantidade_assinada"])

    for product in products:
        pid = product["id_produto"]
        # Saldo ao final do período, calculado pelas movimentações já criadas.
        product_stock[pid] = stock_check[pid]

    for _ in range(90):
        pid = rng.randint(1, len(products))
        adjustment_date = date(rng.randint(START_YEAR, END_YEAR), rng.randint(1, 12), rng.randint(1, 28))
        delta = rng.choice([-2, -1, 1, 2, 3])
        if product_stock[pid] + delta < 0:
            delta = abs(delta)
        product_stock[pid] += delta
        profile = demand_profile[pid]
        movements.append({
            "id_movimentacao": movement_id,
            "data_movimento": adjustment_date.isoformat(),
            "id_produto": pid,
            "tipo_movimento": "ajuste_positivo" if delta > 0 else "ajuste_negativo",
            "quantidade_assinada": delta,
            "referencia_id": f"AJU-{movement_id:06d}",
            "custo_unitario": money(profile["unit_cost"]),
            "observacao": "Ajuste fictício após conferência de estoque",
        })
        movement_id += 1

    sales.sort(key=lambda x: (x["data_venda"], x["id_venda"], x["id_produto"]))
    purchases.sort(key=lambda x: (x["data_recebimento"], x["id_compra"], x["id_produto"]))
    movements.sort(key=lambda x: (x["data_movimento"], x["id_movimentacao"]))
    return sales, purchases, movements


def main() -> None:
    rng = random.Random(SEED)
    categories, suppliers, products, customers, profiles = generate_dimensions(rng)
    calendar = generate_calendar()
    sales, purchases, movements = generate_facts(rng, products, customers, profiles)

    write_csv("dim_categoria.csv", categories, ["id_categoria", "categoria"])
    write_csv("dim_fornecedor.csv", suppliers, ["id_fornecedor", "nome_fornecedor", "cidade", "uf", "prazo_medio_entrega_dias"])
    write_csv("dim_produto.csv", products, ["id_produto", "sku", "nome_produto", "id_categoria", "id_fornecedor", "preco_venda_atual", "custo_unitario_atual", "estoque_minimo", "prazo_reposicao_dias", "ativo"])
    write_csv("dim_cliente.csv", customers, ["id_cliente", "codigo_cliente", "tipo_cliente", "cidade", "uf", "segmento"])
    write_csv("dim_data.csv", calendar, ["data", "ano", "mes_numero", "mes_nome", "trimestre", "dia", "dia_semana", "fim_de_semana"])
    write_csv("fato_vendas.csv", sales, ["id_item_venda", "id_venda", "data_venda", "id_cliente", "id_produto", "quantidade", "preco_unitario", "desconto_percentual", "custo_unitario"])
    write_csv("fato_compras.csv", purchases, ["id_item_compra", "id_compra", "data_pedido", "data_recebimento", "id_fornecedor", "id_produto", "quantidade", "custo_unitario"])
    write_csv("fato_movimentacao_estoque.csv", movements, ["id_movimentacao", "data_movimento", "id_produto", "tipo_movimento", "quantidade_assinada", "referencia_id", "custo_unitario", "observacao"])

    print("Base sintética gerada com sucesso em:", OUTPUT)
    for path in sorted(OUTPUT.glob("*.csv")):
        with path.open(encoding="utf-8-sig") as file:
            row_count = sum(1 for _ in file) - 1
        print(f"- {path.name}: {row_count:,} registros".replace(",", "."))


if __name__ == "__main__":
    main()
