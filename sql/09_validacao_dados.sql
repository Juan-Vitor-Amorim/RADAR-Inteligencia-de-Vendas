
-- ============================================================
-- RADAR
-- 09 - VALIDACAO DA INTEGRIDADE E CONSISTENCIA DOS DADOS
-- Banco: Projeto_Radar
-- PostgreSQL
--
-- Todas as consultas deste arquivo sao de leitura.
-- Nenhum registro sera inserido, atualizado ou removido.
-- ============================================================


-- ============================================================
-- 1. INTEGRIDADE REFERENCIAL
-- Verifica se as chaves estrangeiras apontam para registros
-- existentes nas tabelas relacionadas.
-- Resultado esperado: zero em todas as verificacoes.
-- ============================================================

SELECT
    'vendas -> lojas' AS verificacao,
    COUNT(*) AS registros_invalidos
FROM vendas v
LEFT JOIN lojas l ON l.id = v.id_loja
WHERE l.id IS NULL

UNION ALL

SELECT
    'itens_venda -> vendas',
    COUNT(*)
FROM itens_venda i
LEFT JOIN vendas v ON v.id = i.id_venda
WHERE v.id IS NULL

UNION ALL

SELECT
    'itens_venda -> produtos',
    COUNT(*)
FROM itens_venda i
LEFT JOIN produtos p ON p.sku = i.sku_produto
WHERE p.sku IS NULL

UNION ALL

SELECT
    'historico_estoque -> lojas',
    COUNT(*)
FROM historico_estoque h
LEFT JOIN lojas l ON l.id = h.id_loja
WHERE l.id IS NULL

UNION ALL

SELECT
    'historico_estoque -> produtos',
    COUNT(*)
FROM historico_estoque h
LEFT JOIN produtos p ON p.sku = h.sku_produto
WHERE p.sku IS NULL

UNION ALL

SELECT
    'oportunidades_perdidas -> lojas',
    COUNT(*)
FROM oportunidades_perdidas o
LEFT JOIN lojas l ON l.id = o.id_loja
WHERE l.id IS NULL

UNION ALL

SELECT
    'oportunidades_perdidas -> motivos_perda',
    COUNT(*)
FROM oportunidades_perdidas o
LEFT JOIN motivos_perda m ON m.id = o.id_motivo
WHERE m.id IS NULL

UNION ALL

SELECT
    'oportunidades_perdidas -> produtos',
    COUNT(*)
FROM oportunidades_perdidas o
LEFT JOIN produtos p ON p.sku = o.sku_produto
WHERE o.sku_produto IS NOT NULL
  AND p.sku IS NULL;


-- ============================================================
-- 2. IDENTIFICACAO DE DUPLICIDADES
-- Verifica NSUs, registros de estoque e oportunidades repetidas.
-- Resultado esperado: zero grupos duplicados.
-- ============================================================

-- 2.1. NSUs duplicados

SELECT COUNT(*) AS grupos_nsu_duplicados
FROM (
    SELECT nsu
    FROM vendas
    GROUP BY nsu
    HAVING COUNT(*) > 1
) duplicados;


-- 2.2. Registros de estoque duplicados
-- Uma combinacao de loja, produto e data deve ser unica.

SELECT COUNT(*) AS grupos_estoque_duplicados
FROM (
    SELECT
        id_loja,
        sku_produto,
        data
    FROM historico_estoque
    GROUP BY id_loja, sku_produto, data
    HAVING COUNT(*) > 1
) duplicados;


-- 2.3. Oportunidades com todos os campos principais repetidos

SELECT COUNT(*) AS grupos_oportunidades_duplicadas
FROM (
    SELECT
        id_motivo,
        id_loja,
        data_hora,
        sku_produto,
        qtd_pendente,
        estoque_disponivel,
        valor_estimado
    FROM oportunidades_perdidas
    GROUP BY
        id_motivo,
        id_loja,
        data_hora,
        sku_produto,
        qtd_pendente,
        estoque_disponivel,
        valor_estimado
    HAVING COUNT(*) > 1
) duplicados;


-- ============================================================
-- 3. VALIDACAO DE VALORES NUMERICOS
-- Verifica valores que violam os criterios basicos definidos.
-- Campos opcionais podem receber NULL.
-- Resultado esperado: zero em todas as verificacoes.
-- ============================================================

SELECT
    'produtos: preco menor ou igual a zero' AS verificacao,
    COUNT(*) AS registros_invalidos
FROM produtos
WHERE preco <= 0

UNION ALL

SELECT
    'produtos: custo negativo',
    COUNT(*)
FROM produtos
WHERE custo < 0

UNION ALL

SELECT
    'itens_venda: quantidade menor ou igual a zero',
    COUNT(*)
FROM itens_venda
WHERE qtd <= 0

UNION ALL

SELECT
    'itens_venda: preco menor ou igual a zero',
    COUNT(*)
FROM itens_venda
WHERE preco <= 0

UNION ALL

SELECT
    'historico_estoque: quantidade negativa',
    COUNT(*)
FROM historico_estoque
WHERE qtd_estoque < 0

UNION ALL

SELECT
    'oportunidades_perdidas: quantidade pendente invalida',
    COUNT(*)
FROM oportunidades_perdidas
WHERE qtd_pendente <= 0

UNION ALL

SELECT
    'oportunidades_perdidas: estoque negativo',
    COUNT(*)
FROM oportunidades_perdidas
WHERE estoque_disponivel < 0

UNION ALL

SELECT
    'oportunidades_perdidas: valor estimado negativo',
    COUNT(*)
FROM oportunidades_perdidas
WHERE valor_estimado < 0;


-- ============================================================
-- 4. CONSISTENCIA ENTRE VENDAS E ITENS DE VENDA
-- Toda venda deve possuir pelo menos um item.
-- Todo item deve pertencer a uma venda existente.
-- Resultado esperado: zero nos dois casos.
-- ============================================================

-- 4.1. Vendas sem itens associados

SELECT COUNT(*) AS vendas_sem_itens
FROM vendas v
LEFT JOIN itens_venda i ON i.id_venda = v.id
WHERE i.id IS NULL;


-- 4.2. Itens sem venda correspondente

SELECT COUNT(*) AS itens_sem_venda
FROM itens_venda i
LEFT JOIN vendas v ON v.id = i.id_venda
WHERE v.id IS NULL;


-- ============================================================
-- 5. COBERTURA DO HISTORICO DE ESTOQUE
-- Confere a quantidade de lojas, produtos, dias e registros.
-- Resultado esperado:
-- 20 lojas, 500 produtos, 365 dias e 3.650.000 registros.
-- ============================================================

SELECT
    COUNT(*) AS total_registros,
    COUNT(DISTINCT id_loja) AS lojas,
    COUNT(DISTINCT sku_produto) AS produtos,
    COUNT(DISTINCT data) AS dias,
    MIN(data) AS primeira_data,
    MAX(data) AS ultima_data
FROM historico_estoque;


-- Conferencia da cobertura esperada por loja e produto.
-- Cada combinacao deve possuir 365 registros.

SELECT COUNT(*) AS combinacoes_com_cobertura_incompleta
FROM (
    SELECT
        id_loja,
        sku_produto
    FROM historico_estoque
    GROUP BY id_loja, sku_produto
    HAVING COUNT(DISTINCT data) <> 365
) cobertura_incompleta;


-- ============================================================
-- 6. COBERTURA DO PERIODO DA SIMULACAO
-- Confere se vendas e oportunidades estao dentro de 2025.
-- Resultado esperado: zero registros fora do periodo.
-- ============================================================

SELECT
    'vendas fora do periodo' AS verificacao,
    COUNT(*) AS registros_fora_periodo
FROM vendas
WHERE data_hora < TIMESTAMP '2025-01-01 00:00:00'
   OR data_hora >= TIMESTAMP '2026-01-01 00:00:00'

UNION ALL

SELECT
    'oportunidades fora do periodo',
    COUNT(*)
FROM oportunidades_perdidas
WHERE data_hora < TIMESTAMP '2025-01-01 00:00:00'
   OR data_hora >= TIMESTAMP '2026-01-01 00:00:00';


-- ============================================================
-- 7. CONSISTENCIA DAS OPORTUNIDADES PERDIDAS
-- Verifica se os campos registrados sao coerentes com o motivo.
--
-- Regras consideradas:
-- Indisponibilidade: produto identificado e estoque igual a zero.
-- Quantidade insuficiente: produto identificado, quantidade
-- pendente informada e estoque maior que zero.
-- Preco: produto identificado e valor estimado igual ao preco
-- cadastrado utilizado na geracao.
-- Atendimento e Fila: nao exigem dados de produto ou estoque.
--
-- Resultado esperado:
-- Indisponibilidade: 60 inconsistencias.
-- Quantidade insuficiente: 48 inconsistencias.
-- Preco: 45 inconsistencias.
-- Atendimento: zero.
-- Fila: zero.
-- Total: 153.
-- ============================================================

SELECT
    m.nome AS motivo,
    COUNT(*) AS total_registros,

    COUNT(*) FILTER (
        WHERE CASE
            WHEN m.nome = 'Indisponibilidade' THEN
                o.sku_produto IS NULL
                OR o.qtd_pendente IS NULL
                OR o.estoque_disponivel IS DISTINCT FROM 0
                OR o.valor_estimado IS NULL

            WHEN m.nome = 'Quantidade insuficiente' THEN
                o.sku_produto IS NULL
                OR o.qtd_pendente IS NULL
                OR o.estoque_disponivel IS NULL
                OR o.estoque_disponivel <= 0
                OR o.valor_estimado IS NULL

            WHEN m.nome = 'Preço' THEN
                o.sku_produto IS NULL
                OR o.qtd_pendente IS NULL
                OR o.estoque_disponivel IS NULL
                OR o.estoque_disponivel <= 0
                OR o.valor_estimado IS NULL
                OR o.valor_estimado IS DISTINCT FROM p.preco

            WHEN m.nome IN ('Atendimento', 'Fila') THEN
                o.sku_produto IS NOT NULL
                OR o.qtd_pendente IS NOT NULL
                OR o.estoque_disponivel IS NOT NULL
                OR o.valor_estimado IS NOT NULL

            ELSE FALSE
        END
    ) AS inconsistencias_identificadas

FROM oportunidades_perdidas o
JOIN motivos_perda m ON m.id = o.id_motivo
LEFT JOIN produtos p ON p.sku = o.sku_produto
GROUP BY m.nome
ORDER BY m.nome;


-- ============================================================
-- 8. CONFERENCIA DO TOTAL DE OPORTUNIDADES POR MOTIVO
-- Resultado esperado:
-- Indisponibilidade: 3.163
-- Quantidade insuficiente: 7.230
-- Preco: 1.795
-- Atendimento: 1.500
-- Fila: 1.750
-- Total: 15.438
-- ============================================================

SELECT
    m.nome AS motivo,
    COUNT(o.id) AS total_registros
FROM motivos_perda m
LEFT JOIN oportunidades_perdidas o ON o.id_motivo = m.id
GROUP BY m.id, m.nome
ORDER BY m.id;


-- Total geral de oportunidades perdidas

SELECT COUNT(*) AS total_oportunidades_perdidas
FROM oportunidades_perdidas;


-- ============================================================
-- FIM DAS VALIDACOES
-- ============================================================
