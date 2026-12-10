# RADAR — Documentação da Geração dos Dados

**Projeto:** RADAR — Inteligência de Vendas e Oportunidades Perdidas

**Autor:** Juan Vitor Amorim

**Etapa:** Geração e população de dados

**SGBD:** PostgreSQL

**Linguagem:** Python

## 1. Objetivo

Após a criação do banco de dados e a definição do modelo físico, foi iniciada a etapa de geração e população dos dados fictícios.

O objetivo foi construir uma base que representasse uma rede varejista, permitindo analisar o desempenho comercial, o comportamento do estoque e as oportunidades de venda perdidas por diferentes motivos.

A geração foi dividida em quatro partes:

1. População das tabelas cadastrais.
2. Geração de produtos fictícios.
3. Simulação integrada de vendas, estoque e oportunidades perdidas.
4. Complementação das oportunidades e criação de inconsistências intencionais.

Todos os dados comerciais utilizados no projeto são fictícios.

## 2. População das tabelas cadastrais

Inicialmente, foram inseridos os dados de referência necessários para as demais operações do banco.

### 2.1 Categorias

Foram cadastradas 12 categorias de produtos:

| ID | Categoria |
| :---: | :--- |
| 1 | Medicamentos |
| 2 | Higiene pessoal |
| 3 | Beleza e cuidados |
| 4 | Dermocosméticos |
| 5 | Perfumaria |
| 6 | Bebê e infantil |
| 7 | Vitaminas e suplementos |
| 8 | Cuidados bucais |
| 9 | Primeiros socorros |
| 10 | Ortopedia e mobilidade |
| 11 | Cuidados com a saúde |
| 12 | Conveniência |

### 2.2 Motivos de perda

Foram cadastrados cinco motivos para classificar as oportunidades perdidas:

- Indisponibilidade
- Quantidade insuficiente
- Preço
- Atendimento
- Fila

### 2.3 Lojas

Foram cadastradas 20 lojas fictícias, distribuídas entre a cidade de São Paulo, municípios da Grande São Paulo e outras cidades do estado.

Os cadastros foram utilizados como referência para associar as movimentações comerciais às respectivas unidades.

## 3. Geração dos produtos fictícios

A geração do catálogo foi realizada pelo script `scripts/gerar_produtos.py`.

O script utiliza as bibliotecas `random`, `itertools` e `pathlib` para criar combinações de nomes, gerar valores e exportar os registros para um arquivo SQL.

### 3.1 Regras de geração

O processo segue estas etapas:

1. Define a quantidade de produtos de cada categoria.
2. Combina nomes-base com variações de tamanho, apresentação ou modelo.
3. Seleciona combinações sem repetição dentro do catálogo.
4. Atribui SKUs numéricos únicos, de 100001 a 100500.
5. Gera preços de venda dentro dos intervalos definidos para cada categoria.
6. Calcula custos fictícios entre 45% e 80% do preço de venda.
7. Embaralha os produtos e monta os comandos SQL.

O catálogo possui 500 produtos distribuídos entre as 12 categorias.

| Categoria | Quantidade |
| :--- | :---: |
| Medicamentos | 180 |
| Higiene pessoal | 70 |
| Beleza e cuidados | 45 |
| Dermocosméticos | 35 |
| Perfumaria | 25 |
| Bebê e infantil | 35 |
| Vitaminas e suplementos | 35 |
| Cuidados bucais | 25 |
| Primeiros socorros | 15 |
| Ortopedia e mobilidade | 10 |
| Cuidados com a saúde | 15 |
| Conveniência | 10 |
| **Total** | **500** |

### 3.2 Arquivo gerado

O script exporta os produtos para:

`sql/03_dados_cadastrais_produtos.sql`

O arquivo contém os comandos de inserção na tabela `produtos`, incluindo SKU, nome, categoria, preço de venda e custo.

## 4. Simulação integrada de vendas e estoque

A geração das movimentações comerciais foi realizada pelo script `scripts/gerar_vendas.py`.

Diferentemente do gerador de produtos, esse script se conecta diretamente ao PostgreSQL por meio da biblioteca `psycopg2`, utilizando as credenciais armazenadas no arquivo `.env`.

As configurações de conexão são carregadas com `python-dotenv`.

### 4.1 Configurações da simulação

| Parâmetro | Configuração |
| :--- | :--- |
| Data inicial | 01/01/2025 |
| Duração | 365 dias |
| Lojas | 20 |
| Produtos | 500 |
| Tentativas diárias por loja | 12 a 28 |
| Produtos por tentativa | 1 a 4 |
| Quantidade desejada por produto | 1 a 5 unidades |
| Estoque inicial por produto/loja | 3 a 15 unidades |
| Prazo de reposição | 1 a 5 dias |
| Histórico de demanda | Últimos 7 dias |
| Canais | Loja física, E-commerce e Aplicativo |
| Tamanho dos lotes SQL | 1.000 registros |

A quantidade diária de tentativas é influenciada por um fator aleatório individual de cada loja, enquanto os produtos recebem pesos aleatórios de procura.

As tentativas são distribuídas entre 8h e 21h. A seleção dos canais utiliza os seguintes pesos:

- Loja física: 75%.
- E-commerce: 15%.
- Aplicativo: 10%.

### 4.2 Geração das vendas e dos itens

Cada tentativa de compra seleciona de um a quatro produtos diferentes.

Para cada produto, o script define uma quantidade desejada entre uma e cinco unidades e compara essa quantidade com o estoque disponível.

A quantidade efetivamente vendida corresponde ao menor valor entre a demanda e o estoque disponível.

Quando existe quantidade vendida, o script registra o item na tabela `itens_venda` e associa o registro à respectiva venda.

Cada venda possui um NSU único, data e horário, loja de origem e canal de venda.

Também são aplicados descontos simulados de 0%, 5% ou 10%, com probabilidades diferentes.

### 4.3 Controle e reposição de estoque

O estoque é controlado individualmente para cada combinação de loja e produto.

Durante a simulação, o script mantém um histórico de demanda dos últimos sete dias, considerando também as unidades desejadas que não puderam ser atendidas.

A política de reposição utiliza três parâmetros:

**Estoque de segurança**

Calculado com base em duas vezes a média diária de demanda, respeitando o mínimo de uma unidade.

**Estoque-alvo**

Calculado considerando 14 dias de demanda média, somados ao estoque de segurança.

**Ponto de reposição**

Calculado considerando cinco dias de demanda média, somados ao estoque de segurança.

Quando o saldo de estoque atinge ou fica abaixo do ponto de reposição, uma reposição é programada.

O prazo de recebimento varia aleatoriamente entre um e cinco dias, respeitando os dias restantes da simulação.

Ao final de cada dia, o saldo de todos os produtos de cada loja é registrado na tabela `historico_estoque`.

### 4.4 Geração automática de oportunidades perdidas

Durante as tentativas de compra, o script identifica situações em que a quantidade desejada não pode ser totalmente atendida.

A diferença entre a quantidade desejada e a quantidade vendida é registrada como quantidade pendente.

Dois motivos são gerados automaticamente:

**Indisponibilidade:** quando o estoque disponível é igual a zero.

**Quantidade insuficiente:** quando existe estoque, mas ele não é suficiente para atender toda a demanda.

O valor estimado é calculado multiplicando a quantidade pendente pelo preço-base do produto.

Esses registros são associados à loja, ao produto, à data e ao horário da tentativa.

## 5. Arquivos SQL gerados pela simulação

O script integrado produz três arquivos principais:

| Arquivo | Tabelas populadas |
| :--- | :--- |
| `04_vendas.sql` | `vendas` e `itens_venda` |
| `05_historico_estoque.sql` | `historico_estoque` |
| `06_oportunidades_perdidas.sql` | `oportunidades_perdidas` |

Os arquivos são produzidos em lotes de até 1.000 registros, evitando a necessidade de manter todos os comandos de inserção em memória durante a geração.

A inserção dos itens de venda é realizada após a geração das vendas, respeitando a dependência entre as tabelas.

O gerador também utiliza transações SQL e atualiza as sequências de identificação das tabelas que recebem IDs explicitamente.

## 6. Complementação das oportunidades perdidas

Após a geração automática, foram adicionadas 5.000 oportunidades complementares diretamente pelo PostgreSQL.

Essa etapa ampliou a variedade de motivos registrados, incluindo situações comerciais e operacionais que não dependem exclusivamente da disponibilidade de estoque.

### 6.1 Distribuição dos registros adicionais

| Motivo | Quantidade |
| :--- | :---: |
| Preço | 1.750 |
| Fila | 1.750 |
| Atendimento | 1.500 |
| **Total** | **5.000** |

### 6.2 Critérios de geração

**Preço**

Os registros são associados a produtos que possuíam estoque positivo no histórico de estoque. São preenchidos os campos de loja, produto, quantidade pendente, estoque disponível e valor estimado.

**Fila**

São gerados registros associados a lojas, datas e horários. A distribuição dos horários concentra parte dos eventos nos períodos de 11h a 13h e de 17h a 19h.

**Atendimento**

São gerados registros associados a lojas, datas e horários, sem necessidade de vinculação a um produto específico.

### 6.3 Utilização de inteligência artificial

A elaboração do SQL dessa etapa contou com o auxílio de inteligência artificial.

A ferramenta foi utilizada para apoiar a estruturação das consultas, a distribuição dos registros e a aplicação das regras definidas para cada motivo.

As decisões sobre os campos preenchidos, as quantidades e os critérios de geração foram estabelecidas durante o desenvolvimento. Os comandos foram executados no PostgreSQL e os resultados foram conferidos por consultas de validação.

## 7. Simulação de inconsistências nos dados

Além dos registros válidos, foram inseridas 153 oportunidades intencionalmente inconsistentes na própria tabela `oportunidades_perdidas`.

O objetivo foi criar situações que simulassem possíveis falhas de preenchimento em um processo de registro operacional.

Esses dados permitem testar posteriormente a identificação de valores ausentes, informações divergentes e combinações incompatíveis entre o motivo da perda e os demais campos.

### 7.1 Distribuição das inconsistências

| Cenário | Quantidade |
| :--- | :---: |
| Indisponibilidade com estoque positivo | 30 |
| Indisponibilidade com estoque não informado (`NULL`) | 30 |
| Quantidade insuficiente sem quantidade pendente (`NULL`) | 30 |
| Preço sem valor estimado (`NULL`) | 30 |
| Preço com valor estimado divergente | 15 |
| Quantidade insuficiente com estoque zerado | 18 |
| **Total** | **153** |

Os registros foram distribuídos entre as lojas e produtos cadastrados, com datas dentro do período da simulação.

### 7.2 Utilização de inteligência artificial

A inteligência artificial também foi utilizada como ferramenta de apoio na elaboração do SQL responsável pela geração das inconsistências.

O auxílio envolveu a estruturação das consultas e a implementação das condições necessárias para produzir cada cenário.

As regras de inconsistência foram definidas para representar situações específicas que poderiam ser identificadas durante a validação dos dados.

Após a execução no PostgreSQL, foram realizadas consultas para conferir a quantidade de registros e a distribuição dos problemas inseridos.

Esses registros são artificiais e não representam erros provenientes de uma operação real.

## 8. Resultado final da geração

Após a geração inicial, a complementação das oportunidades e a inserção dos registros inconsistentes, a tabela `oportunidades_perdidas` passou a conter 15.438 registros.

### 8.1 Volume de dados

| Tabela | Registros |
| :--- | ---: |
| `lojas` | 20 |
| `categorias` | 12 |
| `produtos` | 500 |
| `motivos_perda` | 5 |
| `vendas` | 136.604 |
| `itens_venda` | 339.214 |
| `historico_estoque` | 3.650.000 |
| `oportunidades_perdidas` | 15.438 |

### 8.2 Distribuição final das oportunidades perdidas

| Motivo | Registros |
| :--- | ---: |
| Indisponibilidade | 3.163 |
| Quantidade insuficiente | 7.230 |
| Preço | 1.795 |
| Atendimento | 1.500 |
| Fila | 1.750 |
| **Total** | **15.438** |

### 8.3 Considerações

A base gerada reúne dados cadastrais, movimentações comerciais, histórico de estoque e oportunidades perdidas.

A inclusão intencional de inconsistências permite que o projeto avance para uma etapa de análise e tratamento de dados com problemas conhecidos e controlados.

Com a população concluída, o RADAR passa a ter uma base fictícia estruturada para desenvolver consultas SQL, análises com Python e Pandas e, posteriormente, indicadores e dashboards no Power BI.