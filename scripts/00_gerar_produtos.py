
import random
from itertools import product
from pathlib import Path

random.seed(42)

# Categoria: (ID, quantidade, preço mínimo, preço máximo, produtos-base, variações)
categorias = {
    1: (180, 5, 150, [
        "Analgésico", "Antialérgico", "Antigripal", "Antitérmico",
        "Antiácido", "Anti-inflamatório", "Antisséptico", "Antifúngico",
        "Laxante", "Antidiarreico", "Expectorante", "Descongestionante",
        "Colírio lubrificante", "Solução nasal", "Pomada dermatológica",
        "Creme dermatológico", "Protetor gástrico", "Antiespasmódico",
        "Medicamento para tosse", "Medicamento tópico",
        "Solução oral", "Medicamento em gotas",
        "Medicamento em cápsulas", "Medicamento em comprimidos",
        "Xarope medicinal", "Gel medicinal", "Spray medicinal",
        "Solução antisséptica", "Pomada cicatrizante",
        "Creme terapêutico"
    ], [
        "250mg 10 unidades", "250mg 20 unidades",
        "500mg 10 unidades", "500mg 20 unidades",
        "100ml", "20ml"
    ], 8, 120),

    2: (70, 5, 80, [
        "Shampoo", "Condicionador", "Sabonete líquido",
        "Sabonete em barra", "Desodorante aerosol",
        "Desodorante roll-on", "Creme hidratante",
        "Loção corporal", "Lenço umedecido",
        "Algodão", "Hastes flexíveis",
        "Espuma de barbear", "Creme de barbear",
        "Talco corporal"
    ], [
        "90g", "200ml", "400ml", "500ml", "1 unidade"
    ], 3, 45),

    3: (45, 8, 180, [
        "Máscara capilar", "Óleo capilar", "Creme para pentear",
        "Sérum capilar", "Esmalte", "Removedor de esmalte",
        "Creme para mãos", "Loção facial", "Gel de limpeza"
    ], [
        "30ml", "100ml", "200ml", "300ml", "400ml"
    ], 5, 75),

    4: (35, 15, 250, [
        "Protetor solar facial", "Protetor solar corporal",
        "Sérum facial", "Creme antissinais",
        "Gel de limpeza facial", "Água micelar",
        "Hidratante facial"
    ], [
        "30ml", "50ml", "60ml", "100ml", "120ml"
    ], 15, 120),

    5: (25, 10, 150, [
        "Perfume", "Colônia", "Body splash",
        "Água de colônia", "Desodorante perfumado"
    ], [
        "30ml", "50ml", "75ml", "100ml", "200ml"
    ], 8, 100),

    6: (35, 5, 120, [
        "Fralda infantil", "Lenço umedecido infantil",
        "Shampoo infantil", "Sabonete infantil",
        "Pomada para assaduras", "Loção infantil",
        "Talco infantil"
    ], [
        "60 unidades", "100 unidades", "200ml",
        "400ml", "500g"
    ], 5, 75),

    7: (35, 10, 180, [
        "Vitamina C", "Vitamina D", "Multivitamínico",
        "Ômega 3", "Complexo B", "Suplemento de cálcio",
        "Suplemento de magnésio"
    ], [
        "30 cápsulas", "60 cápsulas", "90 cápsulas",
        "30 comprimidos", "60 comprimidos"
    ], 10, 100),

    8: (25, 3, 60, [
        "Creme dental", "Enxaguante bucal",
        "Escova dental", "Fio dental", "Gel dental"
    ], [
        "50g", "90g", "120ml", "250ml", "500ml"
    ], 2, 35),

    9: (15, 3, 80, [
        "Curativo adesivo", "Gaze estéril",
        "Atadura de crepe"
    ], [
        "10 unidades", "20 unidades", "40 unidades",
        "50 unidades", "100 unidades"
    ], 3, 35),

    10: (10, 15, 180, [
        "Tala ortopédica", "Joelheira"
    ], [
        "Tamanho P", "Tamanho M", "Tamanho G",
        "Tamanho GG", "Tamanho único"
    ], 20, 120),

    11: (15, 5, 100, [
        "Termômetro digital", "Medidor de pressão",
        "Oxímetro portátil"
    ], [
        "Modelo básico", "Modelo compacto",
        "Modelo digital", "Modelo portátil",
        "Modelo premium"
    ], 15, 100),

    12: (10, 2, 50, [
        "Água mineral", "Barra de cereal"
    ], [
        "200ml", "350ml", "500ml",
        "1 unidade", "6 unidades"
    ], 1, 20)
}

produtos = []

for id_categoria, dados in categorias.items():
    quantidade, preco_min, preco_max, bases, variacoes, custo_min, custo_max = dados

    combinacoes = [
        f"{base} {variacao}"
        for base, variacao in product(bases, variacoes)
    ]

    escolhidos = random.sample(combinacoes, quantidade)

    for nome in escolhidos:
        preco = round(random.uniform(preco_min, preco_max), 2)

        # Custo fictício entre 45% e 80% do preço de venda
        custo = round(preco * random.uniform(0.45, 0.80), 2)

        produtos.append({
            "sku": 100001 + len(produtos),
            "nome": nome,
            "id_categoria": id_categoria,
            "preco": preco,
            "custo": custo
        })

# Embaralha a ordem dos produtos, mantendo os SKUs únicos
random.shuffle(produtos)

# Monta o SQL
linhas = [
    "-- RADAR | Cadastro de produtos fictícios",
    "INSERT INTO produtos (sku, nome, id_categoria, preco, custo) VALUES"
]

valores = []

for p in produtos:
    nome = p["nome"].replace("'", "''")

    valores.append(
        f"    ({p['sku']}, '{nome}', {p['id_categoria']}, "
        f"{p['preco']:.2f}, {p['custo']:.2f})"
    )

linhas.append(",\n".join(valores) + ";")

# Salva na pasta sql
pasta_projeto = Path(__file__).resolve().parent.parent
pasta_sql = pasta_projeto / "sql"
pasta_sql.mkdir(exist_ok=True)

arquivo = pasta_sql / "03_dados_cadastrais_produtos.sql"
arquivo.write_text("\n".join(linhas), encoding="utf-8")

print(f"Produtos gerados: {len(produtos)}")
print(f"Arquivo SQL criado: {arquivo}")