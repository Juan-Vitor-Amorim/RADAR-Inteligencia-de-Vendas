BEGIN;

WITH gerados AS (
    SELECT
        n,
        (
            DATE '2025-01-01' + ((n * 37) % 365)
        )::TIMESTAMP
        + MAKE_INTERVAL(
            secs => (
                28800 + ((n * 7919) % 50400)
            )::DOUBLE PRECISION
        ) AS data_hora
    FROM GENERATE_SERIES(1, 153) AS serie(n)
),

dados AS (
    SELECT
        g.n,
        g.data_hora,
        l.id AS id_loja,
        p.sku,
        p.preco,

        CASE
            WHEN g.n BETWEEN 1 AND 60
                THEN 'Indisponibilidade'
            WHEN g.n BETWEEN 61 AND 90
                THEN 'Quantidade insuficiente'
            WHEN g.n BETWEEN 91 AND 135
                THEN 'Preço'
            ELSE 'Quantidade insuficiente'
        END AS motivo

    FROM gerados g

    JOIN LATERAL (
        SELECT id
        FROM lojas
        ORDER BY id
        OFFSET ((g.n * 7) % 20)
        LIMIT 1
    ) l ON TRUE

    JOIN LATERAL (
        SELECT sku, preco
        FROM produtos
        ORDER BY sku
        OFFSET ((g.n * 13) % 500)
        LIMIT 1
    ) p ON TRUE
),

inseridos AS (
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
        d.id_loja,
        d.data_hora,
        d.sku,

        CASE
            WHEN d.n BETWEEN 61 AND 90
                THEN NULL
            ELSE 1 + (d.n % 4)
        END,

        CASE
            WHEN d.n BETWEEN 1 AND 30
                THEN 1 + (d.n % 5)

            WHEN d.n BETWEEN 31 AND 60
                THEN NULL

            WHEN d.n BETWEEN 136 AND 153
                THEN 0

            ELSE 1 + (d.n % 5)
        END,

        CASE
            WHEN d.n BETWEEN 61 AND 90
                THEN NULL

            WHEN d.n BETWEEN 91 AND 120
                THEN NULL

            WHEN d.n BETWEEN 121 AND 135
                THEN ROUND(d.preco * 1.5, 2)

            ELSE ROUND(
                d.preco * (1 + (d.n % 4)),
                2
            )
        END

    FROM dados d
    JOIN motivos_perda m
        ON m.nome = d.motivo

    RETURNING id
)

SELECT COUNT(*) AS registros_inseridos
FROM inseridos;

COMMIT;
