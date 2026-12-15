-- Consulta 01: Visão geral das vendas
SELECT
	COUNT(DISTINCT v.id) AS total_vendas,
	SUM(iv.qtd) AS unidades_vendidas,
	ROUND(SUM(iv.qtd * iv.preco), 2) AS faturamento_total,
	ROUND(SUM(iv.qtd * iv.preco) / COUNT(DISTINCT v.id), 2) AS ticket_medio
FROM vendas v

INNER JOIN itens_venda iv
	ON v.id = iv.id_venda

WHERE v.data_hora >= '2025-01-01'
	AND v.data_hora < '2026-01-01';


-- Consulta 02: Desempenho mensal
SELECT
	EXTRACT(MONTH FROM v.data_hora) AS mes,
	COUNT(DISTINCT v.id) AS total_vendas,
	SUM(iv.qtd) AS unidades_vendidas,
	ROUND(SUM(iv.qtd * iv.preco), 2) AS faturamento_total,
	ROUND(SUM(iv.qtd * iv.preco) / COUNT(DISTINCT v.id), 2) AS ticket_medio
FROM vendas v

INNER JOIN itens_venda iv
	ON v.id = iv.id_venda

WHERE v.data_hora >= '2025-01-01'
	AND v.data_hora < '2026-01-01'

GROUP BY mes

ORDER BY mes;


-- Consulta 03: Faturamento por loja
SELECT 
	l.id AS id_loja,
	l.nome AS lojas, 
	COUNT(DISTINCT v.id) AS total_vendas,
	SUM(iv.qtd) AS unidades_vendidas,
	ROUND(SUM(iv.qtd * iv.preco), 2) AS faturamento_total,
	ROUND(SUM(iv.qtd * iv.preco) / COUNT(DISTINCT v.id), 2) AS ticket_medio
FROM vendas v

INNER JOIN itens_venda iv
	ON v.id = iv.id_venda

INNER JOIN lojas l
	ON v.id_loja = l.id

WHERE v.data_hora >= '2025-01-01'
	AND v.data_hora < '2026-01-01'

GROUP BY l.id, lojas

ORDER BY faturamento_total DESC;


-- Consulta 04: Desempenho mensal de cada loja
SELECT
	EXTRACT(MONTH FROM v.data_hora) AS mes,
	l.id AS id_loja,
	l.nome AS loja,
	COUNT(DISTINCT v.id) AS total_vendas,
	SUM(iv.qtd) AS unidades_vendidas,
	ROUND(SUM(iv.qtd * iv.preco), 2) AS faturamento_total,
	ROUND(SUM(iv.qtd * iv.preco) / COUNT(DISTINCT v.id), 2) AS ticket_medio
FROM vendas v

INNER JOIN itens_venda iv
	ON v.id = iv.id_venda

INNER JOIN lojas l
	ON v.id_loja = l.id

WHERE v.data_hora >= '2025-01-01'
	AND v.data_hora < '2026-01-01'

GROUP BY mes, l.id, l.nome

ORDER BY mes, faturamento_total DESC;


-- Consulta 05: Desempenho por categoria
SELECT
	c.nome AS categoria,
	COUNT(DISTINCT v.id) AS total_vendas,
	SUM(iv.qtd) AS unidades_vendidas,
	ROUND(SUM(iv.qtd * iv.preco), 2) AS faturamento_total,
	ROUND(SUM(iv.qtd * iv.preco) / COUNT(DISTINCT v.id), 2) AS ticket_medio
FROM vendas v

INNER JOIN itens_venda iv
	ON v.id = iv.id_venda

INNER JOIN produtos p
	ON iv.sku_produto = p.sku

INNER JOIN categorias c
	ON p.id_categoria = c.id

WHERE v.data_hora >= '2025-01-01'
	AND v.data_hora < '2026-01-01'

GROUP BY c.nome

ORDER BY faturamento_total DESC;


-- Consulta 06: Desempenho por canal de venda
SELECT
	v.canal AS canal,
	COUNT(DISTINCT v.id) AS total_vendas,
	SUM(iv.qtd) AS unidades_vendidas,
	ROUND(SUM(iv.qtd * iv.preco), 2) AS faturamento_total,
	ROUND(SUM(iv.qtd * iv.preco) / COUNT(DISTINCT v.id), 2) AS ticket_medio
FROM vendas v

INNER JOIN itens_venda iv
ON v.id = iv.id_venda

WHERE v.data_hora >= '2025-01-01' AND v.data_hora < '2026-01-01'

GROUP BY canal

ORDER BY faturamento_total DESC;


-- Consulta 07: Desempenho mensal de cada canal
SELECT
	EXTRACT(MONTH FROM v.data_hora) AS mes,
	v.canal AS canal,
	COUNT(DISTINCT v.id) AS total_vendas,
	SUM(iv.qtd) AS unidades_vendidas,
	ROUND(SUM(iv.qtd * iv.preco), 2) AS faturamento_total,
	ROUND(SUM(iv.qtd * iv.preco) / COUNT(DISTINCT v.id), 2) AS ticket_medio
FROM vendas v

INNER JOIN itens_venda iv
ON v.id = iv.id_venda

WHERE v.data_hora >= '2025-01-01' AND v.data_hora < '2026-01-01'

GROUP BY canal, mes

ORDER BY mes, faturamento_total DESC;


-- Consulta 08: Análise dos motivos de oportunidades perdidas
SELECT
	mp.nome AS motivo_perda,
	COUNT(op.id) AS total_ocorrencias,
	COUNT(DISTINCT op.id_loja) AS lojas_afetadas,
	SUM(op.valor_estimado) AS valor_potencial,
	ROUND(AVG(op.valor_estimado), 2) AS valor_medio
FROM oportunidades_perdidas op

INNER JOIN motivos_perda mp
	ON op.id_motivo = mp.id

WHERE op.data_hora >= '2025-01-01'
	AND op.data_hora < '2026-01-01'

GROUP BY motivo_perda

ORDER BY valor_potencial DESC;


-- Consulta 09: Motivos por loja
SELECT
	mp.nome AS motivo_perda,
	l.nome AS loja_afetada,
	COUNT(op.id) AS total_ocorrencias,
	SUM(op.valor_estimado) AS valor_potencial,
	ROUND(AVG(op.valor_estimado), 2) AS valor_medio
FROM oportunidades_perdidas op

INNER JOIN motivos_perda mp
	ON op.id_motivo = mp.id

INNER JOIN lojas l
	ON op.id_loja = l.id

WHERE op.data_hora >= '2025-01-01'
	AND op.data_hora < '2026-01-01'

GROUP BY motivo_perda, loja_afetada

ORDER BY motivo_perda, total_ocorrencias DESC;


-- Consulta 10: Ranking geral das lojas
SELECT
	l.nome AS loja_afetada,
	COUNT(op.id) AS total_ocorrencias,
	SUM(op.valor_estimado) AS valor_potencial,
	ROUND(AVG(op.valor_estimado), 2) AS valor_medio
FROM oportunidades_perdidas op

INNER JOIN lojas l
	ON op.id_loja = l.id

WHERE op.data_hora >= '2025-01-01'
	AND op.data_hora < '2026-01-01'

GROUP BY loja_afetada

ORDER BY total_ocorrencias DESC;


-- Consulta 11: Proporção de oportunidades perdidas por loja
WITH vendas_loja AS (
    SELECT
        id_loja,
        COUNT(*) AS total_vendas
    FROM vendas
	WHERE data_hora >= '2025-01-01'
    AND data_hora < '2026-01-01'
    GROUP BY id_loja),

oportunidades_loja AS (
    SELECT
        id_loja,
        COUNT(*) AS total_ocorrencias
    FROM oportunidades_perdidas
	WHERE data_hora >= '2025-01-01'
    AND data_hora < '2026-01-01'
    GROUP BY id_loja)

SELECT
    l.nome AS loja,
    COALESCE(o.total_ocorrencias, 0) AS total_ocorrencias,
    COALESCE(v.total_vendas, 0) AS total_vendas,
    ROUND(COALESCE(o.total_ocorrencias, 0) * 100.0 /
        NULLIF(COALESCE(v.total_vendas, 0) +
		COALESCE(o.total_ocorrencias, 0), 0),
        2) AS percentual_oportunidades
FROM lojas l

LEFT JOIN vendas_loja v
    ON l.id = v.id_loja

LEFT JOIN oportunidades_loja o
    ON l.id = o.id_loja

ORDER BY percentual_oportunidades DESC;


-- Consulta 12: Oportunidades perdidas por mês
SELECT
    EXTRACT(MONTH FROM op.data_hora) AS mes,
    COUNT(op.id) AS total_ocorrencias,
    COUNT(DISTINCT op.id_loja) AS lojas_afetadas,
    SUM(op.valor_estimado) AS valor_potencial,
    ROUND(AVG(op.valor_estimado), 2) AS valor_medio
FROM oportunidades_perdidas op

WHERE op.data_hora >= '2025-01-01'
    AND op.data_hora < '2026-01-01'

GROUP BY mes

ORDER BY mes;


-- Consulta 13 - Relação entre estoque e oportunidades perdidas
SELECT
    CASE
        WHEN estoque_disponivel = 0 THEN 'Estoque zerado'
        WHEN estoque_disponivel > 0 THEN 'Estoque disponível'
        ELSE 'Estoque não informado'
    END AS situacao_estoque,
    COUNT(*) AS total_oportunidades,
    SUM(qtd_pendente) AS unidades_nao_atendidas,
    SUM(valor_estimado) AS valor_potencial
FROM oportunidades_perdidas

WHERE data_hora >= '2025-01-01'
    AND data_hora < '2026-01-01'

GROUP BY situacao_estoque

ORDER BY total_oportunidades DESC;


-- Consulta 14: Valor financeiro potencial total das oportunidades perdidas
SELECT
    COUNT(*) AS total_oportunidades,
    COUNT(valor_estimado) AS oportunidades_com_valor,
    COUNT(*) - COUNT(valor_estimado) AS oportunidades_sem_valor,
    ROUND(SUM(valor_estimado), 2) AS valor_potencial_total,
    ROUND(AVG(valor_estimado), 2) AS valor_medio_por_oportunidade
FROM oportunidades_perdidas

WHERE data_hora >= '2025-01-01'
    AND data_hora < '2026-01-01';
