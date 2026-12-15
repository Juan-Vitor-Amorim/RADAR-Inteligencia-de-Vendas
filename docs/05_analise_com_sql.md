# 05. Análise exploratória e consultas SQL

**Projeto:** RADAR — Inteligência de Vendas e Oportunidades Perdidas

**Autor:** Juan Vitor Amorim

**Etapa:** Análises exploratórias e consultas SQL

**SGBD:** PostgreSQL

## 1. Objetivo

Com o banco de dados populado e validado, foi iniciada a etapa de análise exploratória utilizando SQL.

O objetivo foi explorar os dados armazenados no PostgreSQL, identificar padrões, calcular indicadores e compreender melhor o desempenho comercial e as oportunidades perdidas na rede fictícia de varejo.

As consultas foram desenvolvidas de forma progressiva, começando por indicadores gerais e avançando para análises por período, loja, canal e motivo de perda.

## 2. Desenvolvimento das análises

As consultas foram organizadas em seis eixos principais:

1. Desempenho de vendas.
2. Desempenho por loja e canal.
3. Produtos e categorias mais vendidos.
4. Oportunidades perdidas por motivo.
5. Valor financeiro potencial das perdas.
6. Relação entre estoque e oportunidades perdidas.

As principais consultas e seus resultados estão apresentados no README principal. Nesta documentação, estão registrados alguns aprofundamentos realizados durante a exploração dos dados.

## 3. Análises complementares

### 3.1. Desempenho mensal de cada loja

A análise mensal por loja permite comparar o desempenho das unidades ao longo do ano, identificando quais lojas lideraram o faturamento, o volume de vendas e o ticket médio em cada período.

**Consulta SQL:**

```sql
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
```

**Destaques da análise:**

| Indicador | Mês | Loja | Resultado |
| :--- | :---: | :--- | :---: |
| Maior faturamento | Maio | Sorocaba Centro | R$ 438.836,94 |
| Menor faturamento | Fevereiro | Vila Mariana | R$ 213.916,80 |
| Maior número de vendas | Maio | Sorocaba Centro | 815 |
| Menor número de vendas | Fevereiro | São Caetano Centro | 389 |
| Maior ticket médio | Junho | São Caetano Centro | R$ 588,38 |
| Menor ticket médio | Janeiro | Santos Centro | R$ 509,58 |

**Liderança de faturamento por mês:**

| Mês | Loja | Faturamento |
| :--- | :--- | :---: |
| Janeiro | Itaquera | R$ 420.524,57 |
| Fevereiro | Itaquera | R$ 362.211,48 |
| Março | Sorocaba Centro | R$ 421.895,43 |
| Abril | Itaquera | R$ 391.747,75 |
| Maio | Sorocaba Centro | R$ 438.836,94 |
| Junho | Itaquera | R$ 382.163,14 |
| Julho | Sorocaba Centro | R$ 403.546,87 |
| Agosto | Itaquera | R$ 413.908,91 |
| Setembro | Itaquera | R$ 380.863,60 |
| Outubro | Itaquera | R$ 388.461,14 |
| Novembro | Sorocaba Centro | R$ 371.039,68 |
| Dezembro | Sorocaba Centro | R$ 414.273,76 |

**Interpretação:**

- Itaquera liderou o faturamento em sete dos doze meses, enquanto Sorocaba Centro liderou em cinco.
- Apesar disso, Sorocaba Centro terminou o ano com o maior faturamento acumulado: R$ 4.655.395,87.
- Itaquera ficou muito próximo, com R$ 4.648.501,96. A diferença entre as duas lojas foi de apenas R$ 6.893,91.
- São Caetano Centro apresentou o maior ticket médio anual, mas não liderou em faturamento.

A análise demonstra a importância de observar conjuntamente o volume de vendas e o ticket médio.

### 3.2. Desempenho mensal de cada canal

Esta consulta permite acompanhar a evolução dos canais de venda ao longo do ano, comparando faturamento, quantidade de vendas e ticket médio.

**Consulta SQL:**

```sql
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
WHERE v.data_hora >= '2025-01-01'
    AND v.data_hora < '2026-01-01'
GROUP BY canal, mes
ORDER BY mes, faturamento_total DESC;
```

**Principais resultados:**

| Indicador | Mês | Resultado |
| :--- | :---: | :---: |
| Maior faturamento da loja física | Julho | R$ 4.792.621,84 |
| Menor faturamento da loja física | Fevereiro | R$ 4.269.362,39 |
| Maior faturamento do e-commerce | Março | R$ 1.006.812,71 |
| Menor faturamento do e-commerce | Novembro | R$ 863.997,52 |
| Maior faturamento do aplicativo | Dezembro | R$ 674.358,75 |
| Menor faturamento do aplicativo | Fevereiro | R$ 574.031,47 |

**Interpretação:**

- A loja física manteve a liderança de faturamento em todos os meses.
- Fevereiro apresentou redução de faturamento nos três canais.
- O aplicativo alcançou seu maior faturamento em dezembro.
- Os tickets médios apresentaram oscilações entre os meses e os canais.

### 3.3. Motivos de perda por loja

O objetivo desta análise foi identificar como os motivos das oportunidades perdidas se distribuem entre as lojas e quais unidades apresentam maior concentração de ocorrências e valor potencial.

**Consulta SQL:**

```sql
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
```

**Destaques por motivo:**

| Motivo | Maior ocorrência | Menor ocorrência |
| :--- | :--- | :--- |
| Atendimento | Itaquera — 98 | Guarulhos — 62 |
| Fila | Osasco — 116 | Mooca — 68 |
| Indisponibilidade | Sorocaba — 212 | Campo Limpo — 107 |
| Preço | Campinas — 114 | Guarulhos — 74 |
| Quantidade insuficiente | Sorocaba — 429 | São Caetano — 293 |

**Destaques financeiros:**

| Indicador | Loja | Resultado |
| :--- | :--- | :---: |
| Maior valor potencial por indisponibilidade | Campinas Centro | R$ 50.454,33 |
| Maior valor potencial por quantidade insuficiente | Sorocaba Centro | R$ 58.472,06 |
| Maior ocorrência de fila | Osasco Centro | 116 ocorrências |

Sorocaba Centro aparece entre os destaques tanto em quantidade insuficiente quanto em indisponibilidade. Já Campinas Centro apresenta o maior valor potencial associado à indisponibilidade.

Os motivos Atendimento e Fila não possuem valor estimado na estrutura da base.

### 3.4. Proporção de oportunidades perdidas por loja

A análise compara a quantidade de oportunidades perdidas com o total de registros de vendas e oportunidades de cada loja.

Para evitar a multiplicação de registros causada pelo relacionamento entre vendas e itens de venda, foram utilizadas CTEs para agregar os dados antes de realizar os JOINs.

**Consulta SQL:**

```sql
WITH vendas_loja AS (
    SELECT
        id_loja,
        COUNT(*) AS total_vendas
    FROM vendas
    WHERE data_hora >= '2025-01-01'
    AND data_hora < '2026-01-01'
    GROUP BY id_loja
),
oportunidades_loja AS (
    SELECT
        id_loja,
        COUNT(*) AS total_ocorrencias
    FROM oportunidades_perdidas
    WHERE data_hora >= '2025-01-01'
    AND data_hora < '2026-01-01'
    GROUP BY id_loja
)
SELECT
    l.nome AS loja,
    COALESCE(o.total_ocorrencias, 0) AS total_ocorrencias,
    COALESCE(v.total_vendas, 0) AS total_vendas,
    ROUND(
        COALESCE(o.total_ocorrencias, 0) * 100.0 /
        NULLIF(
            COALESCE(v.total_vendas, 0) +
            COALESCE(o.total_ocorrencias, 0),
            0
        ),
        2
    ) AS percentual_oportunidades
FROM lojas l
LEFT JOIN vendas_loja v
    ON l.id = v.id_loja
LEFT JOIN oportunidades_loja o
    ON l.id = o.id_loja
ORDER BY percentual_oportunidades DESC;
```

**Destaques:**

| Indicador | Loja | Resultado |
| :--- | :--- | :---: |
| Maior participação | Tatuapé | 11,46% |
| Menor participação | Santo Amaro | 9,10% |
| Maior número absoluto de oportunidades | Itaquera | 902 |
| Menor número absoluto de oportunidades | Campo Limpo | 640 |

**Ressalva metodológica:**

Esse percentual representa a participação dos registros de oportunidades perdidas na soma de vendas e oportunidades registradas. Não representa uma taxa de clientes perdidos, conversão ou perda efetiva de vendas.

Um cliente pode comprar outros produtos e não conseguir adquirir apenas um item específico. Como o banco ainda não possui um identificador que relacione vendas e oportunidades ao mesmo atendimento, não é possível calcular a proporção real de atendimentos afetados.

### 3.5. Oportunidades perdidas por mês

A análise mensal permite observar a distribuição das ocorrências ao longo do ano e acompanhar a variação do valor potencial estimado.

**Consulta SQL:**

```sql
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
```

**Resultados:**

| Mês | Ocorrências | Valor potencial |
| :--- | :---: | :---: |
| Janeiro | 1.988 | R$ 261.180,21 |
| Fevereiro | 1.244 | R$ 145.672,01 |
| Março | 1.259 | R$ 140.968,62 |
| Abril | 1.246 | R$ 145.955,19 |
| Maio | 1.206 | R$ 129.958,24 |
| Junho | 1.155 | R$ 130.059,66 |
| Julho | 1.290 | R$ 152.579,31 |
| Agosto | 1.164 | R$ 118.452,75 |
| Setembro | 1.294 | R$ 149.978,60 |
| Outubro | 1.222 | R$ 135.282,03 |
| Novembro | 1.193 | R$ 137.613,93 |
| Dezembro | 1.177 | R$ 130.628,34 |

**Principais observações:**

- Janeiro apresentou o maior número de ocorrências, com 1.988 registros.
- Junho apresentou o menor número de ocorrências, com 1.155.
- Janeiro também apresentou o maior valor potencial estimado.
- Agosto apresentou o menor valor potencial estimado.
- As 20 lojas registraram oportunidades perdidas em todos os meses.

Como os dados são simulados, esses resultados descrevem o comportamento da base construída e não devem ser interpretados como sazonalidade real do varejo.

### 3.6. Valor financeiro potencial total das perdas

Além das análises por motivo, loja e período, foi realizada uma consulta para consolidar o valor potencial estimado de todas as oportunidades perdidas.

**Consulta SQL:**

```sql
SELECT
    COUNT(*) AS total_oportunidades,
    COUNT(valor_estimado) AS oportunidades_com_valor,
    COUNT(*) - COUNT(valor_estimado) AS oportunidades_sem_valor
    SUM(valor_estimado) AS valor_potencial_total,
    ROUND(AVG(valor_estimado), 2) AS valor_medio_por_oportunidade
FROM oportunidades_perdidas
WHERE data_hora >= '2025-01-01'
    AND data_hora < '2026-01-01';
```

**Resultado:**

| Indicador | Resultado |
| :--- | :---: |
| Total de oportunidades | 15.438 |
| Oportunidades com valor estimado | 12.128 |
| Valor potencial total | R$ 1.778.328,89 |
| Valor médio por oportunidade com estimativa | R$ 146,63 |

O valor total considera somente as oportunidades que possuem estimativa financeira preenchida. Os motivos Atendimento e Fila não possuem valor estimado, conforme as regras de geração dos dados.

Esse resultado representa o potencial financeiro estimado das oportunidades perdidas, não um faturamento comprovadamente perdido.

## 4. Uso de IA

Utilizei ferramentas de IA como apoio na construção e revisão de algumas consultas SQL mais complexas, analisando a lógica aplicada, testando os resultados e buscando compreender os recursos utilizados.

## 5. Arquivos da etapa

As consultas desenvolvidas durante a análise exploratória estão organizadas no seguinte arquivo:

- [`sql/10_analise_exploratoria.sql`](../sql/10_analise_exploratoria.sql)

As principais consultas e os resultados selecionados também estão apresentados no README principal do projeto.

## 6. Conclusão

A análise exploratória permitiu utilizar SQL para transformar os registros armazenados no PostgreSQL em indicadores relacionados ao desempenho comercial e às oportunidades perdidas.

As consultas possibilitaram comparar lojas e canais, identificar categorias relevantes, observar a distribuição dos motivos de perda e estimar o impacto financeiro potencial das ocorrências.

Também foram identificadas limitações da estrutura atual, como a ausência de um identificador de atendimento que permita relacionar vendas e oportunidades perdidas ao mesmo cliente ou interação.

Com essa etapa concluída, os dados estão prontos para serem explorados e tratados com Python e Pandas, dando continuidade ao desenvolvimento do RADAR.