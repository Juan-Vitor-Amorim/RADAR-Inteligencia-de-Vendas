BEGIN;

-- 1. GERAR 1.750 OPORTUNIDADES DE PREÇO
WITH limites AS (
    SELECT MAX(id) AS max_id
    FROM historico_estoque
),

candidatos AS (
    SELECT DISTINCT
        (FLOOR(RANDOM() * max_id) + 1)::INT AS id
    FROM limites,
         GENERATE_SERIES(1, 200000)
),

amostra AS (
    SELECT
        h.id_loja,
        h.sku_produto,
        h.data,
        h.qtd_estoque,
        p.preco
    FROM candidatos c
    JOIN historico_estoque h ON h.id = c.id
    JOIN produtos p ON p.sku = h.sku_produto
    WHERE h.qtd_estoque > 0
    ORDER BY RANDOM()
    LIMIT 1750
)

INSERT INTO oportunidades_perdidas (
    id_motivo,
    id_loja,
    data_hora,
    sku_produto,
    qtd_pendente,
    estoque_disponivel,
    valor_estimado
)
SELECT
    m.id,
    a.id_loja,
    a.data::TIMESTAMP
        + MAKE_INTERVAL(
            secs => (
                9 * 3600
                + FLOOR(RANDOM() * 12 * 3600)::INT
            )
        ),
    a.sku_produto,
    1,
    a.qtd_estoque,
    a.preco
FROM amostra a
CROSS JOIN motivos_perda m
WHERE m.nome = 'Preço';


-- 2. GERAR 1.750 OPORTUNIDADES DE FILA
WITH lojas_lista AS (
    SELECT ARRAY_AGG(id ORDER BY id) AS ids
    FROM lojas
)

INSERT INTO oportunidades_perdidas (
    id_motivo,
    id_loja,
    data_hora
)
SELECT
    m.id,
    l.ids[
        1 + FLOOR(
            RANDOM() * ARRAY_LENGTH(l.ids, 1)
        )::INT
    ],
    (
        DATE '2025-01-01'
        + FLOOR(RANDOM() * 365)::INT
    )::TIMESTAMP
    + MAKE_INTERVAL(
        secs => CASE
            WHEN RANDOM() < 0.5 THEN
                11 * 3600 + FLOOR(RANDOM() * 3 * 3600)::INT
            ELSE
                17 * 3600 + FLOOR(RANDOM() * 3 * 3600)::INT
        END
    )
FROM GENERATE_SERIES(1, 1750)
CROSS JOIN lojas_lista l
CROSS JOIN motivos_perda m
WHERE m.nome = 'Fila';


-- 3. GERAR 1.500 OPORTUNIDADES DE ATENDIMENTO
WITH lojas_lista AS (
    SELECT ARRAY_AGG(id ORDER BY id) AS ids
    FROM lojas
)

INSERT INTO oportunidades_perdidas (
    id_motivo,
    id_loja,
    data_hora
)
SELECT
    m.id,
    l.ids[
        1 + FLOOR(
            RANDOM() * ARRAY_LENGTH(l.ids, 1)
        )::INT
    ],
    (
        DATE '2025-01-01'
        + FLOOR(RANDOM() * 365)::INT
    )::TIMESTAMP
    + MAKE_INTERVAL(
        secs => (
            9 * 3600
            + FLOOR(RANDOM() * 12 * 3600)::INT
        )
    )
FROM GENERATE_SERIES(1, 1500)
CROSS JOIN lojas_lista l
CROSS JOIN motivos_perda m
WHERE m.nome = 'Atendimento';

COMMIT;