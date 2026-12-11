"""
Gera os arquivos CSV com dados FICTICIOS usados no projeto.

Como usar (na pasta do projeto):
    python scripts/gerar_dados.py

A semente fixa (SEED) garante que os dados saiam sempre iguais.
Nenhum dado aqui e real: nomes, valores e datas foram inventados para estudo.
"""

import csv
import random
from datetime import date, timedelta
from pathlib import Path

SEED = 42
ANO = 2025
PASTA_DADOS = Path(__file__).resolve().parent.parent / "dados"

random.seed(SEED)
PASTA_DADOS.mkdir(exist_ok=True)


def salvar(nome_arquivo, cabecalho, linhas):
    """Grava uma lista de linhas em um arquivo CSV (separador virgula, UTF-8)."""
    with open(PASTA_DADOS / nome_arquivo, "w", newline="", encoding="utf-8") as f:
        escritor = csv.writer(f)
        escritor.writerow(cabecalho)
        escritor.writerows(linhas)


# ---------------------------------------------------------------- clientes
nomes_clientes = [
    "Alfa Distribuidora", "Beta Industrial", "Cedro Comercial", "Delta Servicos",
    "Eixo Logistica", "Faro Varejo", "Gama Tecnologia", "Horizonte Alimentos",
    "Ipe Materiais", "Jaguar Embalagens", "Kappa Consultoria", "Lume Moveis",
    "Marte Autopecas", "Nodo Sistemas", "Onix Papelaria", "Prisma Cosmeticos",
    "Quartzo Construcoes", "Rota Transportes", "Sol Nascente Hortifruti", "Topazio Confeccoes",
]
segmentos = ["Varejo", "Industria", "Servicos"]
cidades = ["Sao Paulo", "Campinas", "Curitiba", "Belo Horizonte", "Porto Alegre", "Rio de Janeiro"]

clientes = []
for i, nome in enumerate(nomes_clientes, start=1):
    clientes.append([i, nome, random.choice(segmentos), random.choice(cidades)])
salvar("clientes.csv", ["id_cliente", "nome", "segmento", "cidade"], clientes)

# ------------------------------------------------------------------ vendas
# categoria: (preco minimo, preco maximo, margem de custo minima e maxima)
categorias = {
    "Produtos": (80, 400, 0.55, 0.72),
    "Servicos": (500, 2500, 0.35, 0.50),
    "Assinaturas": (150, 900, 0.20, 0.35),
}
vendas = []
id_venda = 1
for mes in range(1, 13):
    qtd_vendas_mes = random.randint(26, 40)
    for _ in range(qtd_vendas_mes):
        dia = random.randint(1, 28)
        categoria = random.choices(list(categorias), weights=[5, 3, 2])[0]
        pmin, pmax, cmin, cmax = categorias[categoria]
        preco = round(random.uniform(pmin, pmax), 2)
        custo = round(preco * random.uniform(cmin, cmax), 2)
        quantidade = random.randint(1, 20) if categoria == "Produtos" else random.randint(1, 5)
        vendas.append([
            id_venda,
            date(ANO, mes, dia).isoformat(),
            random.randint(1, len(clientes)),
            categoria,
            quantidade,
            preco,
            custo,
        ])
        id_venda += 1
salvar(
    "vendas.csv",
    ["id_venda", "data_venda", "id_cliente", "categoria", "quantidade", "preco_unitario", "custo_unitario"],
    vendas,
)

# ----------------------------------------------------------------- orcamento
# O orcamento fica perto da receita realizada, com uma variacao aleatoria,
# para que a comparacao orcado x realizado seja realista.
receita_real = {}
for v in vendas:
    mes = int(v[1][5:7])
    chave = (mes, v[3])
    receita_real[chave] = receita_real.get(chave, 0) + v[4] * v[5]

orcamento = []
for mes in range(1, 13):
    for categoria in categorias:
        base = receita_real.get((mes, categoria), 0)
        orcado = round(base * random.uniform(0.90, 1.12), -2)
        orcamento.append([f"{ANO}-{mes:02d}", categoria, orcado])
salvar("orcamento.csv", ["mes", "categoria", "receita_orcada"], orcamento)

# ------------------------------------------------------------- fornecedores
fornecedores = [
    [1, "Imobiliaria Central", "Aluguel"],
    [2, "Agencia Pixel", "Marketing"],
    [3, "Nuvem Prime", "Tecnologia"],
    [4, "Rapido Express", "Logistica"],
    [5, "Contabil Norte", "Servicos Profissionais"],
    [6, "Papel & Cia", "Materiais"],
    [7, "Energia Brasil Sul", "Utilidades"],
    [8, "Software Facil", "Tecnologia"],
    [9, "Transporte Veloz", "Logistica"],
    [10, "Midia Digital Plus", "Marketing"],
]
salvar("fornecedores.csv", ["id_fornecedor", "nome", "categoria"], fornecedores)

# ------------------------------------------------------------- contas a pagar
DATA_BASE = date(ANO, 12, 31)  # data de referencia usada nas consultas
contas = []
id_conta = 1
for _ in range(180):
    fornecedor = random.choice(fornecedores)
    emissao = date(ANO, 1, 1) + timedelta(days=random.randint(0, 340))
    vencimento = emissao + timedelta(days=30)
    valor = round(random.uniform(800, 18000), 2)
    # Algumas contas ficam sem pagamento (em aberto); as demais pagam com
    # antecedencia ou atraso aleatorio.
    if vencimento >= date(ANO, 9, 15) and random.random() < 0.45:
        pagamento = ""
    else:
        pagamento = (vencimento + timedelta(days=random.randint(-3, 20))).isoformat()
        if pagamento > DATA_BASE.isoformat():
            pagamento = ""
    contas.append([
        id_conta, fornecedor[0], emissao.isoformat(), vencimento.isoformat(),
        pagamento, valor, fornecedor[2],
    ])
    id_conta += 1
salvar(
    "contas_pagar.csv",
    ["id_conta", "id_fornecedor", "data_emissao", "data_vencimento", "data_pagamento", "valor", "centro_custo"],
    contas,
)

print("Arquivos gerados em:", PASTA_DADOS)
print(f"clientes={len(clientes)} vendas={len(vendas)} orcamento={len(orcamento)} "
      f"fornecedores={len(fornecedores)} contas_pagar={len(contas)}")
