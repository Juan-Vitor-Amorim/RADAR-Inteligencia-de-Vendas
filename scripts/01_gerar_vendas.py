import os
import random
import psycopg2
from math import ceil
from collections import deque

from pathlib import Path
from datetime import date, datetime, timedelta
from dotenv import load_dotenv


# CONFIGURAÇÕES
MODO_TESTE = False  # False = gerar o ano inteiro

DATA_INICIAL = date(2025, 1, 1)
DIAS = 30 if MODO_TESTE else 365

VENDAS_MIN = 8 if MODO_TESTE else 12
VENDAS_MAX = 14 if MODO_TESTE else 28

TAMANHO_LOTE = 1000
CANAIS = ["Loja física", "E-commerce", "Aplicativo"]

BASE_DIR = Path(__file__).resolve().parent.parent
PASTA_SQL = BASE_DIR / "sql"
PASTA_SQL.mkdir(exist_ok=True)

ARQUIVO_VENDAS = PASTA_SQL / "04_vendas.sql"
ARQUIVO_TEMP = PASTA_SQL / "04_itens_temp.sql"
ARQUIVO_ESTOQUE = PASTA_SQL / "05_historico_estoque.sql"
ARQUIVO_OPORTUNIDADES = PASTA_SQL / "06_oportunidades_perdidas.sql"

load_dotenv(BASE_DIR / ".env")
random.seed(42)


# CONEXÃO COM O POSTGRESQL
conexao = psycopg2.connect(
    host=os.getenv("DB_HOST"),
    port=os.getenv("DB_PORT"),
    dbname=os.getenv("DB_NAME"),
    user=os.getenv("DB_USER"),
    password=os.getenv("DB_PASSWORD")
)

cursor = conexao.cursor()

cursor.execute("SELECT id FROM lojas ORDER BY id")
lojas = [linha[0] for linha in cursor.fetchall()]

cursor.execute("SELECT sku, preco FROM produtos ORDER BY sku")
produtos = cursor.fetchall()

cursor.execute("SELECT id, nome FROM motivos_perda")
motivos_perda = {
    nome: id_motivo
    for id_motivo, nome in cursor.fetchall()
}

motivos_necessarios = {
    "Indisponibilidade",
    "Quantidade insuficiente"
}

if not motivos_necessarios.issubset(motivos_perda):
    raise ValueError("Cadastre os motivos de perda necessários no banco.")

# Selecionar lojas para o teste
lojas_alvo = lojas[:1] if MODO_TESTE else lojas

# Consultar IDs disponíveis
cursor.execute("SELECT COALESCE(MAX(id), 0) FROM vendas")
id_venda = cursor.fetchone()[0] + 1

cursor.execute("SELECT COALESCE(MAX(id), 0) FROM itens_venda")
id_item = cursor.fetchone()[0] + 1

cursor.execute("SELECT COALESCE(MAX(id), 0) FROM historico_estoque")
id_estoque = cursor.fetchone()[0] + 1

# Verificar se já existem dados no período
data_final = DATA_INICIAL + timedelta(days=DIAS)

cursor.execute("""
    SELECT COUNT(*)
    FROM vendas
    WHERE id_loja = ANY(%s)
      AND data_hora >= %s
      AND data_hora < %s
""", (lojas_alvo, DATA_INICIAL, data_final))

vendas_existentes = cursor.fetchone()[0]

cursor.execute("""
    SELECT COUNT(*)
    FROM historico_estoque
    WHERE id_loja = ANY(%s)
      AND data >= %s
      AND data < %s
""", (lojas_alvo, DATA_INICIAL, data_final))

estoque_existente = cursor.fetchone()[0]

cursor.execute("""
    SELECT COUNT(*)
    FROM oportunidades_perdidas
    WHERE id_loja = ANY(%s)
      AND data_hora >= %s
      AND data_hora < %s
""", (lojas_alvo, DATA_INICIAL, data_final))

oportunidades_existentes = cursor.fetchone()[0]

cursor.close()
conexao.close()

if len(lojas) != 20 or len(produtos) != 500:
    raise ValueError("Confira o cadastro: são esperadas 20 lojas e 500 produtos.")

if not lojas_alvo or not produtos:
    raise ValueError("Não foram encontrados dados para a geração.")

if (
    vendas_existentes > 0
    or estoque_existente > 0
    or oportunidades_existentes > 0
):
    raise ValueError(
        "Já existem vendas, estoque ou oportunidades no período selecionado. "
        "Limpe os dados anteriores antes de gerar novamente."
    )


# PARÂMETROS DA SIMULAÇÃO
fatores_lojas = {
    loja: random.uniform(0.75, 1.25)
    for loja in lojas_alvo
}

# Produtos com diferentes níveis de procura
pesos_produtos = [
    random.uniform(0.5, 3.0)
    for _ in produtos
]

# Estoque inicial e parâmetros individuais
estoques = {}
reposicoes_agendadas = {}
historico_demanda = {}

for loja in lojas_alvo:
    for sku, preco in produtos:
        chave = (loja, sku)

        estoque_inicial = random.randint(3, 15)

        estoques[chave] = estoque_inicial
        reposicoes_agendadas[chave] = None
        historico_demanda[chave] = deque(maxlen=7)

# LOTES E CONTADORES
lote_vendas = []
lote_itens = []
lote_estoque = []
lote_oportunidades = []

total_vendas = 0
total_itens = 0
total_registros_estoque = 0
total_unidades_nao_atendidas = 0
total_reposicoes = 0
total_oportunidades = 0

def agendar_reposicao(chave, dia):

    dias_restantes = DIAS - dia - 1

    if dias_restantes > 0:
        prazo = random.randint(1, min(5, dias_restantes))
        reposicoes_agendadas[chave] = dia + prazo

def escrever_lote(arquivo, tabela, colunas, registros):

    if not registros:
        return

    valores = ",\n".join(
        "(" + ", ".join(registro) + ")"
        for registro in registros
    )

    arquivo.write(
        f"INSERT INTO {tabela} ({colunas}) "
        f"OVERRIDING SYSTEM VALUE VALUES\n{valores};\n\n"
    )

    registros.clear()


# GERAÇÃO INTEGRADA
with open(ARQUIVO_VENDAS, "w", encoding="utf-8") as sql, \
     open(ARQUIVO_TEMP, "w", encoding="utf-8") as temp, \
     open(ARQUIVO_ESTOQUE, "w", encoding="utf-8") as estoque_sql, \
     open(ARQUIVO_OPORTUNIDADES, "w", encoding="utf-8") as oportunidades_sql:

    sql.write("BEGIN;\n\n")
    estoque_sql.write("BEGIN;\n\n")
    oportunidades_sql.write("BEGIN;\n\n")

    for dia in range(DIAS):

        data_atual = DATA_INICIAL + timedelta(days=dia)
        demanda_dia = {chave: 0 for chave in estoques}

        for loja in lojas_alvo:

            # 1. RECEBER REPOSIÇÕES AGENDADAS
            for sku, preco in produtos:

                chave = (loja, sku)

                if reposicoes_agendadas[chave] == dia:

                    # Média da demanda dos últimos 7 dias registrados
                    if historico_demanda[chave]:
                        media_diaria = (
                            sum(historico_demanda[chave])
                            / len(historico_demanda[chave])
                        )
                    else:
                        media_diaria = 0

                    estoque_seguranca = max(1, ceil(media_diaria * 2))

                    estoque_alvo = ceil(media_diaria * 14) + estoque_seguranca

                    quantidade_repor = max(0, estoque_alvo - estoques[chave])

                    estoques[chave] += quantidade_repor

                    if quantidade_repor > 0:
                        total_reposicoes += 1

                    reposicoes_agendadas[chave] = None

            # 2. GERAR E ORDENAR TENTATIVAS DE COMPRA
            quantidade = round(
                random.randint(VENDAS_MIN, VENDAS_MAX)
                * fatores_lojas[loja]
            )

            tentativas = []

            for _ in range(quantidade):

                horario = datetime.combine(
                    data_atual,
                    datetime.min.time()
                ) + timedelta(
                    seconds=random.randint(8 * 3600, 21 * 3600)
                )

                canal = random.choices(
                    CANAIS,
                    weights=[75, 15, 10]
                )[0]

                tentativas.append((horario, canal))

            tentativas.sort(key=lambda tentativa: tentativa[0])

            for horario, canal in tentativas:

                quantidade_itens = random.randint(1, 4)

                # Escolher produtos sem repetir na mesma venda
                produtos_venda = []

                while len(produtos_venda) < quantidade_itens:

                    produto = random.choices(
                        produtos,
                        weights=pesos_produtos,
                        k=1
                    )[0]

                    if produto not in produtos_venda:
                        produtos_venda.append(produto)

                itens_da_venda = []

                # 3. CONSULTAR ESTOQUE E REGISTRAR VENDAS
                for sku, preco_base in produtos_venda:

                    chave = (loja, sku)

                    qtd_desejada = random.randint(1, 5)
                    estoque_disponivel = estoques[chave]
                    demanda_dia[chave] += qtd_desejada

                    qtd_vendida = min(
                        qtd_desejada,
                        estoque_disponivel
                    )

                    qtd_pendente = qtd_desejada - qtd_vendida

                    total_unidades_nao_atendidas += qtd_pendente

                    if qtd_pendente > 0:

                        motivo = (
                            "Indisponibilidade"
                            if estoque_disponivel == 0
                             else "Quantidade insuficiente"
                        )

                        id_motivo = motivos_perda[motivo]

                        valor_estimado = round(
                            qtd_pendente * float(preco_base),
                            2
                        )

                        lote_oportunidades.append((
                            str(id_motivo),
                            str(loja),
                            f"'{horario:%Y-%m-%d %H:%M:%S}'",
                            str(sku),
                            str(qtd_pendente),
                            str(estoque_disponivel),
                            f"{valor_estimado:.2f}"
                        ))

                        total_oportunidades += 1

                    # 3. REGISTRAR VENDA E DESCONTAR ESTOQUE
                    if qtd_vendida > 0:

                        estoques[chave] -= qtd_vendida

                        desconto = random.choices(
                            [1.0, 0.95, 0.90],
                            weights=[80, 15, 5]
                        )[0]

                        preco = round(
                            float(preco_base) * desconto,
                            2
                        )

                        itens_da_venda.append((
                            str(id_item),
                            str(id_venda),
                            str(sku),
                            str(qtd_vendida),
                            f"{preco:.2f}"
                        ))

                        id_item += 1
                        total_itens += 1


                    # 4. PROGRAMAR REPOSIÇÃO
                    # Média da demanda recente, considerando os dias anteriores
                    # e a demanda parcial do dia atual
                    demanda_recente = list(historico_demanda[chave])

                    if demanda_dia[chave] > 0:
                        demanda_recente.append(demanda_dia[chave])

                    media_diaria = (
                        sum(demanda_recente) / len(demanda_recente)
                        if demanda_recente
                        else 0
                    )

                    estoque_seguranca = max(1, ceil(media_diaria * 2))

                    ponto_reposicao = (
                        ceil(media_diaria * 5)
                        + estoque_seguranca
                    )

                    if (
                        estoques[chave] <= ponto_reposicao
                        and reposicoes_agendadas[chave] is None
                    ):
                        agendar_reposicao(chave, dia)

                # 5. REGISTRAR A VENDA SE HOUVER ITENS
                if itens_da_venda:

                    nsu = f"{id_venda:012d}"

                    lote_vendas.append((
                        str(id_venda),
                        f"'{nsu}'",
                        f"'{horario:%Y-%m-%d %H:%M:%S}'",
                        str(loja),
                        f"'{canal}'"
                    ))

                    lote_itens.extend(itens_da_venda)

                    id_venda += 1
                    total_vendas += 1

                # Gravar vendas em lotes
                if len(lote_vendas) >= TAMANHO_LOTE:
                    escrever_lote(
                        sql,
                        "vendas",
                        "id, nsu, data_hora, id_loja, canal",
                        lote_vendas
                    )

                if len(lote_itens) >= TAMANHO_LOTE:
                    escrever_lote(
                        temp,
                        "itens_venda",
                        "id, id_venda, sku_produto, qtd, preco",
                        lote_itens
                    )

                if len(lote_oportunidades) >= TAMANHO_LOTE:
                    escrever_lote(
                        oportunidades_sql,
                        "oportunidades_perdidas",
                        "id_motivo, id_loja, data_hora, sku_produto, "
                        "qtd_pendente, estoque_disponivel, valor_estimado",
                        lote_oportunidades
                    )

            # 6. REGISTRAR ESTOQUE NO FINAL DO DIA
            for sku, preco in produtos:

                chave = (loja, sku)

                # Guardar a demanda total do produto neste dia
                historico_demanda[chave].append(demanda_dia[chave])                

                lote_estoque.append((
                    str(id_estoque),
                    str(loja),
                    str(sku),
                    f"'{data_atual}'",
                    str(estoques[(loja, sku)])
                ))

                id_estoque += 1
                total_registros_estoque += 1

                if len(lote_estoque) >= TAMANHO_LOTE:
                    escrever_lote(
                        estoque_sql,
                        "historico_estoque",
                        "id, id_loja, sku_produto, data, qtd_estoque",
                        lote_estoque
                    )

    # 7. GRAVAR OS ÚLTIMOS LOTES
    escrever_lote(
        sql,
        "vendas",
        "id, nsu, data_hora, id_loja, canal",
        lote_vendas
    )

    escrever_lote(
        temp,
        "itens_venda",
        "id, id_venda, sku_produto, qtd, preco",
        lote_itens
    )

    escrever_lote(
        estoque_sql,
        "historico_estoque",
        "id, id_loja, sku_produto, data, qtd_estoque",
        lote_estoque
    )

    escrever_lote(
        oportunidades_sql,
        "oportunidades_perdidas",
        "id_motivo, id_loja, data_hora, sku_produto, "
        "qtd_pendente, estoque_disponivel, valor_estimado",
        lote_oportunidades
    )

    estoque_sql.write("""
SELECT setval(
    pg_get_serial_sequence('historico_estoque', 'id'),
    (SELECT MAX(id) FROM historico_estoque)
);

COMMIT;
""")

    oportunidades_sql.write("""
    COMMIT;
    """)

# 8. INSERIR ITENS DEPOIS DAS VENDAS
with open(ARQUIVO_VENDAS, "a", encoding="utf-8") as sql:

    with open(ARQUIVO_TEMP, "r", encoding="utf-8") as temp:
        sql.write(temp.read())

    sql.write("""
SELECT setval(
    pg_get_serial_sequence('vendas', 'id'),
    (SELECT MAX(id) FROM vendas)
);

SELECT setval(
    pg_get_serial_sequence('itens_venda', 'id'),
    (SELECT MAX(id) FROM itens_venda)
);

COMMIT;
""")

ARQUIVO_TEMP.unlink()

print("Simulação integrada gerada com sucesso!")
print(f"Lojas: {len(lojas_alvo)}")
print(f"Produtos: {len(produtos)}")
print(f"Dias: {DIAS}")
print(f"Vendas: {total_vendas:,}")
print(f"Itens vendidos: {total_itens:,}")
print(f"Registros de estoque: {total_registros_estoque:,}")
print(f"Reposições realizadas: {total_reposicoes:,}")
print(f"Oportunidades perdidas: {total_oportunidades:,}")
print(f"Unidades não atendidas: {total_unidades_nao_atendidas:,}")
print(f"Arquivo de vendas: {ARQUIVO_VENDAS}")
print(f"Arquivo de estoque: {ARQUIVO_ESTOQUE}")
print(f"Arquivo de oportunidades: {ARQUIVO_OPORTUNIDADES}")