 <a id="Sumário"></a>
<div align="center">

# 📡 RADAR

<img width="250" height="250" alt="RADAR" src="https://github.com/user-attachments/assets/b737b824-5d4b-40c2-832a-0b422a7b4638" />

### Inteligência de Vendas e Oportunidades Perdidas

**Business Intelligence & Data Analytics**

Transformando dados operacionais em inteligência para decisões estratégicas.

![Status](https://img.shields.io/badge/Status-Em%20desenvolvimento-orange)
![Python](https://img.shields.io/badge/Python-Data%20Analysis-blue)
![SQL](https://img.shields.io/badge/SQL-Database-blue)
![Power BI](https://img.shields.io/badge/Power%20BI-Analytics-yellow)

---

<a href="#Introdução">📌 Introdução</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
<a href="#Origem">💡 Origem</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
<a href="#Problema">🧠 Problema de negócio</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
<a href="#Objetivos">🎯 Objetivos</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
<a href="#Tecnologias">🚀 Tecnologias</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
<a href="#Escopo">📁 Escopo</a>

<a href="#Resultados">🏆 Resultados esperados</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
<a href="#BancoDeDados">🗄️ Banco de dados</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
<a href="#GeracaoDados">📊 Geração e população dos dados</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
<a href="#ValidacaoDados">🔎 Validação dos dados</a>

<a href="#ProximosPassos">👣 Próximos passos</a>

---

🚧 **Status: Em desenvolvimento** 🚧

</div>

<a id="Introdução"></a>
## 📌 1. Sobre o projeto

O RADAR é um projeto de Business Intelligence desenvolvido para analisar o desempenho comercial e identificar oportunidades de vendas não realizadas em uma rede fictícia de varejo.

A proposta é transformar dados operacionais em informações estratégicas, permitindo identificar problemas, encontrar padrões e avaliar oportunidades de melhoria nos resultados das lojas.

<a href="#Sumário">📖 Voltar ao Sumário</a>

<a id="Origem"></a>
## 💡 2. Como surgiu a ideia

O RADAR surgiu a partir de uma competição interna da empresa onde trabalho, que buscava incentivar os colaboradores a apresentarem ideias de melhoria para o negócio.

Foi nesse contexto que desenvolvi uma proposta voltada à identificação e ao acompanhamento de oportunidades de vendas perdidas. A ideia era transformar situações que normalmente passam despercebidas na rotina das lojas em informações mensuráveis, permitindo identificar problemas recorrentes e encontrar oportunidades de melhoria nos resultados comerciais.

A proposta foi apresentada na competição, mas não foi selecionada. Na minha percepção, talvez a finalidade e o potencial da ideia não tenham sido plenamente compreendidos durante a avaliação.

Mesmo sem conquistar a seleção, decidi não abandonar o projeto.

Resolvi colocar a ideia em prática por conta própria, transformando a proposta inicial em um projeto de dados mais completo. Assim nasceu o RADAR: uma oportunidade de desenvolver uma solução que considero relevante e, ao mesmo tempo, aplicar na prática os conhecimentos que venho adquirindo em Ciência da Computação e Análise de Dados.

O que começou como uma ideia de melhoria operacional se tornou um projeto envolvendo modelagem de dados, banco de dados relacional, SQL, Python, análise de dados e Business Intelligence.

<a href="#Sumário">📖 Voltar ao Sumário</a>

<a id="Problema"></a>
## 🧠 3. Problema de negócio

A empresa possui dificuldades para identificar e mensurar o impacto de problemas operacionais sobre suas oportunidades comerciais.

Situações como indisponibilidade de produtos, estoque insuficiente, problemas de atendimento e questões relacionadas a preços podem impedir a concretização de vendas.

O RADAR busca organizar essas informações para responder perguntas como:

- Quais lojas apresentam maior volume de oportunidades perdidas?
- Quais são os principais motivos que impedem a realização de vendas?
- Quais produtos apresentam maior frequência de indisponibilidade?
- Qual é o valor financeiro potencial das oportunidades perdidas?
- Existem padrões de perdas relacionados a dias, horários ou lojas específicas?

<a href="#Sumário">📖 Voltar ao Sumário</a>

<a id="Objetivos"></a>
## 🎯 4. Objetivos

- Analisar o desempenho comercial das lojas.
- Identificar padrões de oportunidades perdidas.
- Avaliar problemas de disponibilidade de produtos.
- Estimar o valor potencial das oportunidades não concretizadas.
- Identificar os principais fatores que impactam negativamente as vendas.
- Desenvolver recomendações orientadas por dados.

<a href="#Sumário">📖 Voltar ao Sumário</a>

<a id="Tecnologias"></a>
## 🚀 5. Tecnologias

- Python
- Pandas
- PostgreSQL
- SQL
- brModelo
- Power BI
- Git e GitHub

<a href="#Sumário">📖 Voltar ao Sumário</a>

<a id="Escopo"></a>
## 📁 6. Escopo

O projeto utiliza uma base de dados fictícia, construída para simular a operação de uma rede de varejo.

- **20 lojas fictícias**
- **500 produtos**
- **12 meses de dados**
- Registros de vendas e itens vendidos.
- Histórico de estoque.
- Registro de oportunidades perdidas e seus respectivos motivos.
- Registros intencionalmente inconsistentes para as etapas de validação e tratamento.

<a href="#Sumário">📖 Voltar ao Sumário</a>

<a id="Resultados"></a>
## 🏆 7. Resultados esperados

Ao final do desenvolvimento, o RADAR deverá apresentar uma solução analítica composta por:

- Banco de dados relacional estruturado no PostgreSQL.
- Base de dados fictícia com informações de vendas, produtos, estoque e oportunidades perdidas.
- Consultas SQL para extração e análise de informações.
- Processo de tratamento e análise de dados utilizando Python e Pandas.
- Indicadores de desempenho comercial e oportunidades perdidas.
- Dashboard interativo desenvolvido no Power BI.

O objetivo é demonstrar, na prática, como dados operacionais podem ser organizados, tratados e transformados em informações úteis para a tomada de decisão.

<a href="#Sumário">📖 Voltar ao Sumário</a>

<a id="BancoDeDados"></a>
## 🗄️ 8. Construção do banco de dados

Para analisar os dados, precisamos primeiro ter dados!

Como o objetivo é desenvolver um projeto completo de análise, decidi construir meu próprio banco de dados, em vez de depender exclusivamente de uma base pronta disponível na internet.

O banco é relacional e foi desenvolvido no PostgreSQL. Sua estrutura foi planejada para organizar as informações de maneira consistente, estabelecer relacionamentos entre os dados e permitir consultas analíticas posteriormente.

Antes de começar a criar as tabelas, precisamos definir como essas informações serão organizadas. Por isso, o desenvolvimento do banco começa pela modelagem de dados.

### 8.1. Modelagem conceitual

A primeira etapa foi a construção do **modelo conceitual**, utilizando o brModelo.

Na computação, a modelagem conceitual permite representar visualmente as entidades de um sistema e os relacionamentos entre elas, sem entrar inicialmente nos detalhes técnicos de implementação.

Nessa etapa, foram identificadas oito entidades principais:

| Entidade | Descrição |
|---|---|
| Lojas | Cadastro das lojas da rede. |
| Categorias | Classificação dos produtos. |
| Produtos | Cadastro dos produtos comercializados. |
| Vendas | Registro das vendas realizadas. |
| Itens de venda | Produtos e quantidades presentes em cada venda. |
| Histórico de estoque | Registros de estoque por loja e produto. |
| Motivos de perda | Classificação dos motivos das oportunidades perdidas. |
| Oportunidades perdidas | Registro das oportunidades comerciais não concretizadas. |

O resultado foi um diagrama que representa a estrutura geral do banco e como essas entidades se relacionam:

<img width="1014" height="585" alt="Modelo conceitual" src="https://github.com/user-attachments/assets/adf9ec39-a9ff-46bf-a018-014ee9a83cdc" />

**VEJA MAIS EM:** [`docs/00_modelagem_conceitual.md`](docs/00_modelagem_conceitual.md) e [`pdf/00_modelo_conceitual-BRM.pdf`](pdf/00_modelo_conceitual-BRM.pdf).

### 8.2. Modelagem lógica

Com a estrutura conceitual definida, avançamos para o **modelo lógico**.

Diferentemente da etapa anterior, agora detalhamos como as informações serão organizadas dentro de cada tabela.

Foram definidos:

- Atributos de cada entidade.
- Tipos de dados.
- Chaves primárias (PK).
- Chaves estrangeiras (FK).
- Campos obrigatórios e opcionais (`NOT NULL` e `NULL`).
- Restrições de unicidade (`UNIQUE`).

Essa etapa permite transformar o diagrama conceitual em uma estrutura mais próxima da implementação no banco de dados:

<img width="735" height="688" alt="Modelo lógico" src="https://github.com/user-attachments/assets/1a342477-7823-45ff-b52d-71067bd9052f" />

**VEJA MAIS EM:** [`docs/01_modelagem_logica.md`](docs/01_modelagem_logica.md) e [`pdf/01_modelo_logico-BRM.pdf`](pdf/01_modelo_logico-BRM.pdf).

### 8.3. Modelagem física

Com o modelo lógico definido, a próxima etapa foi implementar a estrutura do banco de dados no **PostgreSQL**.

Foram criadas as oito tabelas, seus relacionamentos, chaves primárias e estrangeiras, além das restrições e regras de integridade necessárias para manter a consistência dos dados.

#### Exemplo de criação da tabela `oportunidades_perdidas`:

```sql
CREATE TABLE oportunidades_perdidas (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_motivo INT NOT NULL,
    id_loja INT NOT NULL,
    data_hora TIMESTAMP NOT NULL,
    sku_produto INT,
    qtd_pendente INT CHECK (qtd_pendente > 0),
    estoque_disponivel INT CHECK (estoque_disponivel >= 0),
    valor_estimado NUMERIC(12,2) CHECK (valor_estimado >= 0),

    FOREIGN KEY (id_motivo) REFERENCES motivos_perda(id),
    FOREIGN KEY (id_loja) REFERENCES lojas(id),
    FOREIGN KEY (sku_produto) REFERENCES produtos(sku)
);
```

Durante a implementação, também foram ajustadas algumas regras que não puderam ser representadas diretamente no modelo lógico devido às limitações da ferramenta de modelagem.

As oito tabelas foram conferidas por meio de uma consulta ao catálogo do PostgreSQL, desenvolvida com auxílio de IA.

#### Consulta de conferência:

```sql
SELECT
    c.table_name AS tabela,
    c.column_name AS coluna,
    c.data_type AS tipo,
    c.is_nullable AS nulo,
    CASE
        WHEN EXISTS (
            SELECT 1
            FROM information_schema.table_constraints tc
            JOIN information_schema.key_column_usage kcu
                ON tc.constraint_name = kcu.constraint_name
                AND tc.table_schema = kcu.table_schema
                AND tc.table_name = kcu.table_name
            WHERE tc.constraint_type = 'PRIMARY KEY'
                AND kcu.table_schema = c.table_schema
                AND kcu.table_name = c.table_name
                AND kcu.column_name = c.column_name
        ) THEN 'PK'

        WHEN EXISTS (
            SELECT 1
            FROM information_schema.table_constraints tc
            JOIN information_schema.key_column_usage kcu
                ON tc.constraint_name = kcu.constraint_name
                AND tc.table_schema = kcu.table_schema
                AND tc.table_name = kcu.table_name
            WHERE tc.constraint_type = 'FOREIGN KEY'
                AND kcu.table_schema = c.table_schema
                AND kcu.table_name = c.table_name
                AND kcu.column_name = c.column_name
        ) THEN 'FK'

        ELSE '-'
    END AS chave

FROM information_schema.columns c
WHERE c.table_schema = 'public'
ORDER BY c.table_name, c.ordinal_position;
```

O resultado dessa etapa é a estrutura física do banco de dados, pronta para receber os dados que serão utilizados nas análises.

#### Dicionário de dados

| Tabela | Coluna | Tipo de dado | Nulo? | Chave |
| :--- | :--- | :--- | :---: | :---: |
| **`categorias`** | `id` | `integer` | Não | `PK` |
| | `nome` | `varchar` | Não | — |
| **`produtos`** | `sku` | `integer` | Não | `PK` |
| | `nome` | `varchar` | Não | — |
| | `id_categoria` | `integer` | Sim | `FK` |
| | `preco` | `numeric` | Não | — |
| | `custo` | `numeric` | Não | — |
| **`lojas`** | `id` | `integer` | Não | `PK` |
| | `nome` | `varchar` | Não | — |
| | `cidade` | `varchar` | Não | — |
| | `estado` | `char` | Não | — |
| **`historico_estoque`** | `id` | `integer` | Não | `PK` |
| | `id_loja` | `integer` | Não | `FK` |
| | `sku_produto` | `integer` | Não | `FK` |
| | `data` | `date` | Não | — |
| | `qtd_estoque` | `integer` | Não | — |
| **`vendas`** | `id` | `integer` | Não | `PK` |
| | `nsu` | `varchar` | Não | — |
| | `data_hora` | `timestamp` | Não | — |
| | `id_loja` | `integer` | Não | `FK` |
| | `canal` | `varchar` | Não | — |
| **`itens_venda`** | `id` | `integer` | Não | `PK` |
| | `id_venda` | `integer` | Não | `FK` |
| | `sku_produto` | `integer` | Não | `FK` |
| | `qtd` | `integer` | Não | — |
| | `preco` | `numeric` | Não | — |
| **`motivos_perda`** | `id` | `integer` | Não | `PK` |
| | `nome` | `varchar` | Não | — |
| **`oportunidades_perdidas`** | `id` | `integer` | Não | `PK` |
| | `id_motivo` | `integer` | Não | `FK` |
| | `id_loja` | `integer` | Não | `FK` |
| | `data_hora` | `timestamp` | Não | — |
| | `sku_produto` | `integer` | Sim | `FK` |
| | `qtd_pendente` | `integer` | Sim | — |
| | `estoque_disponivel` | `integer` | Sim | — |
| | `valor_estimado` | `numeric` | Sim | — |

Além das chaves apresentadas, o banco possui restrições de unicidade e validações de valores, como `UNIQUE`, `CHECK` e regras de obrigatoriedade.

### 8.4. Estrutura final do banco de dados (`Projeto_Radar`)

#### Diagrama Entidade-Relacionamento (DER):

Clique no diagrama para visulizar e editá-lo no Mermaid:

[![](https://mermaid.ink/img/pako:eNqlVV1P2zAU_SuWnwsqHR9t3iqabdkG6drAw1TJsuJL6hH7BtvJgNL_PqUp0ICBAnlI5PuV43PPtRc0RQE0oGBGkmeGq5kmhJDjYRJ-iyfRcEoWjaV-pHaQgSFSkPHPR3M654anDgyruLmROiMaFTT-ZfP5Hk2TeBIdxyycJvHvs3CLso9mluNfTr56fPayZIVBUTps-QV3UL_485QrJxhYh1dlG2KUhKdTdh6ejobvA1eBFu9DtwHl0ahLBUampDCQYgvZr_jHp_vg96dScOGLIGAdF20YJ3ESncdTNg4nW1G0hSzicTxJzk6j0XAUNoWj0VZb3aBfoZOVn1-fcpxU9d5Uwf5JN8fSsdrCblE3gmFzNPxDrWQFaAHawXPvWm9MSFuglhXkz_te8RxNrUypnjI_nsSjsyT2EmMvy3eJYIOblDvI0Mg2QR4dbprT0ro2utXIfFCftvx0Z3xN9iida557purubmcHF57zKSAFWlvKJx14JV6hlu4B4pqVdfzm4fJ65XZkfbZIgQzUk2hsol8YoICArjCvwDe5d2-kpjm3Vl7IlHuIejHLQCatu9_9xv2xRvqA_I0frHmrC_Jc3nLaoZmRggbOlNChCozi9ZKu9Dajbg4KZjQgM2pAlNc7KeZoZnSml7RDC67_IKr7bINlNqfBBc8trJw0WNBrGvQO9nYP-91B92Cv19sf9AeHHXpDg_0vu93B0aDX7Q96_b3Do2WH3q6qdXf7RwcdCqJu-Elzg64u0uV_R9g9aQ?type=png)](https://mermaid.live/edit#pako:eNqtVdtS2zAQ_RWNngMTUi6J3zLEbd0WnCaGh45nNBprcVQsrZFktxDy7x3nUlyilNDiB4-tvejo7NnVnGYogAYUzEjy3HCVmlQTQsj5MAk_xJNoOCXzzVrzSO0gB0OkIOPPbUM244ZnDgyrubmXOicaFWw8FpuPj9E0iSfReczCaRJ_vQr3TP9kYAV-5-S912pvK1YaFJXDZx6CO2he3Bd25wQD6_Cu2gYcJeHllF2Hl6Ph66HWoMXrsbZgtZd1pcDIjJQGMtzC-SX-9Ea18ntkUnDh9yFgHRfbkC7iJLqOp2wcTvYmb08ZxeN4klxdRqPhKFxtEI32Pn6rQAqdrHfx79eak6o5ryrZD-lmWDnWrLAH1CuBsRka_s8FZyVoAdqBz77WKBPSlqhlDYVPHzUv0DR6lspXlfEkHl0l8Q6y7G31arG0-Mq4gxyNfE6aV7ttQ1ZZt4112Xb_oWpbvUnl_ELw9AjXvNjRmY-PBwc498y_gJRobSW36vOXCIVauhbYNU_riPbIein7n77NvJICGagtf1z572i8gICusajB3_uPLwRnBbdW3siMe0nbGWcgl9Y98dC6tdZ4f-N_cZM1h01SXsgHTjs0N1LQwJkKOlSBUbz5pfMmOKVuBgpSGpCUGhDVz4MMCzQpTfWCdmjJ9TdEtYk2WOUzGtzwwsLSSIM5_UmD3snR4Wm_O-ieHPV6x4P-4LRD72lw_O6wOzgb9Lr9Qa9_dHq26NCHZbbuYf_spENBNOW_WN3dyyt88QsE8W5_)

**VEJA MAIS EM:** [`sql/00_modelo_fisico.sql`](sql/00_modelo_fisico.sql) e [`docs/02_modelagem_fisica.md`](docs/02_modelagem_fisica.md).

<a href="#Sumário">📖 Voltar ao Sumário</a>

<a id="GeracaoDados"></a>
## 📊 9. Geração e população dos dados

Com a estrutura do banco de dados criada, a próxima etapa foi popular as tabelas cadastrais e desenvolver mecanismos para gerar dados fictícios que representassem o funcionamento de uma rede varejista.

A geração foi dividida em etapas: primeiro, a população dos cadastros básicos e a criação do catálogo de produtos; depois, a simulação integrada de vendas, itens vendidos, movimentações de estoque e oportunidades perdidas. Por fim, foram complementados os registros de oportunidades e adicionadas inconsistências intencionais para as próximas etapas de tratamento.

### 9.1. População das tabelas cadastrais

Antes de gerar as movimentações comerciais, foi necessário inserir os dados que serviriam de referência para as demais tabelas.

#### Categorias e motivos de perda

As tabelas `categorias` e `motivos_perda` foram preenchidas diretamente por meio de comandos SQL.

```sql
INSERT INTO categorias (nome) VALUES
    ('Medicamentos'),
    ('Higiene pessoal'),
    ('Beleza e cuidados'),
    ('Dermocosméticos'),
    ('Perfumaria'),
    ('Bebê e infantil'),
    ('Vitaminas e suplementos'),
    ('Cuidados bucais'),
    ('Primeiros socorros'),
    ('Ortopedia e mobilidade'),
    ('Cuidados com a saúde'),
    ('Conveniência');

INSERT INTO motivos_perda (nome) VALUES
    ('Indisponibilidade'),
    ('Quantidade insuficiente'),
    ('Preço'),
    ('Atendimento'),
    ('Fila');
```

**Resultado da população:**

| Tipo | ID | Descrição |
| :--- | :---: | :--- |
| Categoria | 1 | Medicamentos |
| Categoria | 2 | Higiene pessoal |
| Categoria | 3 | Beleza e cuidados |
| Categoria | 4 | Dermocosméticos |
| Categoria | 5 | Perfumaria |
| Categoria | 6 | Bebê e infantil |
| Categoria | 7 | Vitaminas e suplementos |
| Categoria | 8 | Cuidados bucais |
| Categoria | 9 | Primeiros socorros |
| Categoria | 10 | Ortopedia e mobilidade |
| Categoria | 11 | Cuidados com a saúde |
| Categoria | 12 | Conveniência |
| Motivo de perda | 1 | Indisponibilidade |
| Motivo de perda | 2 | Quantidade insuficiente |
| Motivo de perda | 3 | Preço |
| Motivo de perda | 4 | Atendimento |
| Motivo de perda | 5 | Fila |

#### Cadastro das lojas

Foram cadastradas 20 lojas fictícias, distribuídas entre a capital paulista, municípios da Grande São Paulo e outras cidades do estado.

```sql
INSERT INTO lojas (nome, cidade, estado) VALUES
    ('Jardim Miriam', 'São Paulo', 'SP'),
    ('Vila Mariana', 'São Paulo', 'SP'),
    ('Pinheiros', 'São Paulo', 'SP'),
    ('Tatuapé', 'São Paulo', 'SP'),
    ('Santana', 'São Paulo', 'SP'),
    ('Santo Amaro', 'São Paulo', 'SP'),
    ('Itaquera', 'São Paulo', 'SP'),
    ('Mooca', 'São Paulo', 'SP'),
    ('Lapa', 'São Paulo', 'SP'),
    ('Campo Limpo', 'São Paulo', 'SP'),
    ('Santo André Centro', 'Santo André', 'SP'),
    ('São Bernardo Centro', 'São Bernardo do Campo', 'SP'),
    ('São Caetano Centro', 'São Caetano do Sul', 'SP'),
    ('Guarulhos Centro', 'Guarulhos', 'SP'),
    ('Osasco Centro', 'Osasco', 'SP'),
    ('Diadema Centro', 'Diadema', 'SP'),
    ('Santos Centro', 'Santos', 'SP'),
    ('Campinas Centro', 'Campinas', 'SP'),
    ('Sorocaba Centro', 'Sorocaba', 'SP'),
    ('Ribeirão Preto Centro', 'Ribeirão Preto', 'SP');
```

**Resultado da população:**

| ID | Bairro / Região | Cidade | Estado |
| :---: | :--- | :--- | :---: |
| 13 | Jardim Miriam | São Paulo | SP |
| 14 | Vila Mariana | São Paulo | SP |
| 15 | Pinheiros | São Paulo | SP |
| 16 | Tatuapé | São Paulo | SP |
| 17 | Santana | São Paulo | SP |
| 18 | Santo Amaro | São Paulo | SP |
| 19 | Itaquera | São Paulo | SP |
| 20 | Mooca | São Paulo | SP |
| 21 | Lapa | São Paulo | SP |
| 22 | Campo Limpo | São Paulo | SP |
| 23 | Santo André Centro | Santo André | SP |
| 24 | São Bernardo Centro | São Bernardo do Campo | SP |
| 25 | São Caetano Centro | São Caetano do Sul | SP |
| 26 | Guarulhos Centro | Guarulhos | SP |
| 27 | Osasco Centro | Osasco | SP |
| 28 | Diadema Centro | Diadema | SP |
| 29 | Santos Centro | Santos | SP |
| 30 | Campinas Centro | Campinas | SP |
| 31 | Sorocaba Centro | Sorocaba | SP |
| 32 | Ribeirão Preto Centro | Ribeirão Preto | SP |

### 9.2. Geração dos produtos fictícios

Para criar o catálogo de produtos, foi desenvolvido o script `scripts/00_gerar_produtos.py`.

O script utiliza Python para combinar nomes-base e variações, produzindo nomes fictícios e únicos dentro do catálogo.

**O script realiza as seguintes operações:**

1. Define as 12 categorias e a quantidade de produtos de cada uma.
2. Combina nomes-base com diferentes variações de apresentação.
3. Seleciona aleatoriamente 500 combinações sem repetição.
4. Gera SKUs numéricos únicos, de 100001 a 100500.
5. Define preços de venda conforme os intervalos de cada categoria.
6. Calcula custos fictícios entre 45% e 80% do preço de venda.
7. Embaralha os produtos e monta os comandos SQL.
8. Exporta o resultado para `sql/03_dados_cadastrais_produtos.sql`.

**Fluxo simplificado do script de geração:**

```python
# 1. Importar bibliotecas
import random
from itertools import product
from pathlib import Path

# 2. Definir categorias, quantidades e características

# 3. Gerar nomes combinando produtos e variações

# 4. Sortear preços e calcular custos

# 5. Atribuir SKUs únicos e organizar os registros

# 6. Converter os produtos em comandos SQL

# 7. Salvar o arquivo na pasta sql/
```

A implementação completa está disponível em [`scripts/00_gerar_produtos.py`](scripts/00_gerar_produtos.py).

**Resultado do script para o PostgreSQL:**

```sql
INSERT INTO produtos (sku, nome, id_categoria, preco, custo) VALUES
    (100301, 'Creme antissinais 60ml', 4, 167.71, 125.47),
    (100084, 'Medicamento em cápsulas 500mg 10 unidades', 1, 15.91, 12.08),
    (100433, 'Enxaguante bucal 50g', 8, 16.87, 11.07),
    -- continua com mais 497 produtos...
```

*Exemplo ilustrativo de registros gerados; os valores efetivos são definidos aleatoriamente pelo script.*

**Distribuição dos produtos:**

| ID | Categoria | Quantidade | Faixa de SKU |
| :---: | :--- | :---: | :--- |
| 1 | Medicamentos | 180 | 100001–100180 |
| 2 | Higiene pessoal | 70 | 100181–100250 |
| 3 | Beleza e cuidados | 45 | 100251–100295 |
| 4 | Dermocosméticos | 35 | 100296–100330 |
| 5 | Perfumaria | 25 | 100331–100355 |
| 6 | Bebê e infantil | 35 | 100356–100390 |
| 7 | Vitaminas e suplementos | 35 | 100391–100425 |
| 8 | Cuidados bucais | 25 | 100426–100450 |
| 9 | Primeiros socorros | 15 | 100451–100465 |
| 10 | Ortopedia e mobilidade | 10 | 100466–100475 |
| 11 | Cuidados com a saúde | 15 | 100476–100490 |
| 12 | Conveniência | 10 | 100491–100500 |
| **Total** | **12 categorias** | **500** | **100001–100500** |

Foram gerados **500 produtos fictícios**, com identificadores únicos, preços de venda e custos simulados.

### 9.3. Geração integrada de vendas, itens de venda, histórico de estoque e oportunidades perdidas

Com os cadastros preparados, foi desenvolvido o script `scripts/01_gerar_vendas.py`, responsável por realizar uma simulação integrada da operação comercial.

Diferentemente da geração de produtos, esse script se conecta diretamente ao PostgreSQL para consultar os cadastros existentes e utiliza essas informações como referência para construir a simulação.

#### Funcionamento do gerador

O script foi desenvolvido para:

1. Carregar as configurações de conexão por meio do arquivo `.env`.
2. Conectar ao PostgreSQL utilizando `psycopg2`.
3. Consultar as 20 lojas, os 500 produtos e os motivos de perda cadastrados.
4. Inicializar o estoque de cada produto em cada loja.
5. Simular tentativas de compra ao longo de 365 dias.
6. Gerar vendas e seus respectivos itens, respeitando o estoque disponível.
7. Registrar as unidades desejadas que não puderam ser atendidas.
8. Controlar a demanda recente e programar reposições de estoque.
9. Registrar diariamente a posição de estoque de cada produto em cada loja.
10. Exportar os registros em arquivos SQL, utilizando lotes de até 1.000 registros.

**Fluxo simplificado do script:**

```python
# 1. Importar bibliotecas e definir configurações

# 2. Localizar as pastas e carregar as variáveis do .env

# 3. Conectar ao PostgreSQL

# 4. Consultar lojas, produtos e motivos de perda

# 5. Inicializar estoques e parâmetros da simulação

# 6. Gerar tentativas de compra e registrar vendas

# 7. Controlar demanda e programar reposições

# 8. Registrar o histórico diário de estoque

# 9. Registrar oportunidades perdidas

# 10. Exportar os registros para arquivos SQL
```

A implementação completa está disponível em [`scripts/01_gerar_vendas.py`](scripts/01_gerar_vendas.py).

#### Parâmetros da simulação

| Indicador | Configuração |
|---|---:|
| Período | 01/01/2025 a 31/12/2025 |
| Lojas participantes | 20 |
| Produtos | 500 |
| Tentativas diárias por loja | 12 a 28 |
| Produtos por tentativa de compra | 1 a 4 |
| Quantidade desejada por produto | 1 a 5 unidades |
| Estoque inicial por produto/loja | 3 a 15 unidades |
| Prazo de reposição | 1 a 5 dias |
| Histórico de demanda | Últimos 7 dias |
| Canais de venda | 3 |
| Tamanho dos lotes SQL | 1.000 registros |

As tentativas de compra são distribuídas entre 8h e 21h. Os canais são sorteados com pesos de 75% para loja física, 15% para e-commerce e 10% para aplicativo.

Os produtos também recebem pesos aleatórios de procura, permitindo que alguns tenham maior probabilidade de serem selecionados durante a simulação.

#### Controle de estoque e reposição

A cada tentativa de compra, o script compara a quantidade desejada com o estoque disponível.

Quando existe estoque suficiente, a quantidade é vendida e descontada do saldo. Quando o estoque não atende integralmente à demanda, a diferença é registrada como uma oportunidade perdida.

A reposição considera a demanda recente de cada produto em cada loja:

- O histórico mantém os últimos sete dias de demanda.
- O estoque de segurança corresponde a duas vezes a média diária, respeitando o mínimo de uma unidade.
- O estoque-alvo considera 14 dias de demanda média, somados ao estoque de segurança.
- O ponto de reposição considera cinco dias de demanda média, somados ao estoque de segurança.
- O prazo de recebimento varia de um a cinco dias.

As reposições são registradas no controle interno da simulação e refletidas no histórico diário de estoque.

#### Arquivos SQL gerados

A execução do script produz três arquivos principais:

**`sql/04_vendas.sql`**

Contém os comandos de inserção das tabelas `vendas` e `itens_venda`.

```sql
-- Dados gerados para a tabela vendas:
INSERT INTO vendas (id, nsu, data_hora, id_loja, canal)
OVERRIDING SYSTEM VALUE VALUES
(1, '000000000001', '2025-01-01 09:23:55', 13, 'Loja física'),
(2, '000000000002', '2025-01-01 09:55:51', 13, 'E-commerce'),
-- continua com mais de 136,6 mil vendas...

-- Dados gerados para a tabela itens_venda:
INSERT INTO itens_venda (id, id_venda, sku_produto, qtd, preco)
OVERRIDING SYSTEM VALUE VALUES
(1, 1, 100167, 1, 83.32),
(2, 2, 100468, 5, 174.67),
-- continua com mais de 339,2 mil itens em vendas......
```
---

**`sql/05_historico_estoque.sql`**

Contém os registros diários de estoque de cada produto em cada loja.

```sql
INSERT INTO historico_estoque
(id, id_loja, sku_produto, data, qtd_estoque)
OVERRIDING SYSTEM VALUE VALUES
(1, 13, 100001, '2025-01-01', 8),
(2, 13, 100002, '2025-01-01', 6),
(3, 13, 100003, '2025-01-01', 13);
-- continua com mais de 3,6 milhões de registros...
```
#### PS: ☝️ Não foi possível realizar o upload do arquivo acima por exceder o limite de tamanho. O documento corresponde a um dos resultados gerados pelo script de simulação de vendas, totalizando 3,6 milhões de registros de estoque : )

---

**`sql/06_oportunidades_perdidas.sql`**

Contém as oportunidades identificadas durante a simulação, relacionadas à indisponibilidade e à quantidade insuficiente.

```sql
INSERT INTO oportunidades_perdidas
(id_motivo, id_loja, data_hora, sku_produto,
 qtd_pendente, estoque_disponivel, valor_estimado)
VALUES
(2, 13, '2025-01-01 11:17:13', 100213, 1, 3, 38.61),
(2, 14, '2025-01-01 16:52:55', 100466, 1, 4, 70.00);
-- continua...
```

---

*Os registros acima são exemplos ilustrativos da estrutura dos arquivos gerados.*

#### Resultado da simulação

A geração anual foi concluída com sucesso, produzindo os seguintes resultados:

| Indicador | Resultado |
|---|---:|
| Lojas | 20 |
| Produtos | 500 |
| Período | 365 dias |
| Vendas | **136.604** |
| Itens vendidos | **339.214** |
| Registros de estoque | **3.650.000** |
| Reposições realizadas | **88.140** |
| Oportunidades perdidas iniciais | **10.285** |
| Unidades não atendidas | **21.539** |

As 136.604 vendas representam uma média aproximada de 18,71 vendas por loja/dia. Cada venda possui um NSU único, data e horário, loja de origem e canal de venda.

Os 339.214 itens estão associados às respectivas vendas, contendo SKU do produto, quantidade e preço praticado.

O histórico de estoque registra diariamente os 500 produtos nas 20 lojas, totalizando 3,65 milhões de registros.

### 9.4. Complementação das oportunidades perdidas

Após a simulação inicial, foi identificada a necessidade de ampliar os registros de oportunidades perdidas para contemplar motivos que não dependem exclusivamente da disponibilidade de estoque.

Foram adicionadas **5.000 oportunidades**, distribuídas entre três motivos:

| Motivo | Registros adicionais |
|---|---:|
| Preço | 1.750 |
| Fila | 1.750 |
| Atendimento | 1.500 |
| **Total** | **5.000** |

Os registros foram gerados por meio de comandos SQL executados diretamente no PostgreSQL.

A geração respeitou as características de cada motivo:

- **Preço:** utiliza informações de loja, produto, estoque disponível, quantidade pendente e valor estimado.
- **Fila:** registra a loja, a data e o horário do evento, com maior concentração em períodos de movimento.
- **Atendimento:** registra a loja, a data e o horário, sem exigir associação a um produto específico.

Os comandos utilizados estão organizados nos arquivos:

- [`sql/07_oportunidades_complementares.sql`](sql/07_oportunidades_complementares.sql)

#### Uso de inteligência artificial

A elaboração dos comandos SQL contou com o auxílio de inteligência artificial, utilizada como ferramenta de apoio para estruturar as consultas, organizar as regras de geração e produzir registros fictícios compatíveis com o modelo relacional.

As regras de distribuição, os campos necessários para cada motivo e os critérios de geração foram definidos durante o desenvolvimento do projeto. Os comandos foram revisados, executados no PostgreSQL e tiveram seus resultados conferidos por consultas SQL.

### 9.5. Simulação de inconsistências nos dados

Além dos registros válidos, foram adicionadas **153 oportunidades intencionalmente inconsistentes** à própria tabela `oportunidades_perdidas`.

O objetivo foi simular erros que poderiam ocorrer durante o preenchimento de um formulário operacional e que eventualmente chegariam ao banco de dados.

Foram consideradas situações como:

| Inconsistência simulada | Quantidade |
|---|---:|
| Indisponibilidade com estoque positivo | 30 |
| Indisponibilidade com estoque não informado (`NULL`) | 30 |
| Quantidade insuficiente sem quantidade pendente (`NULL`) | 30 |
| Preço sem valor estimado (`NULL`) | 30 |
| Preço com valor estimado divergente | 15 |
| Quantidade insuficiente com estoque zerado | 18 |
| **Total** | **153** |

Esses registros foram criados intencionalmente para permitir a aplicação de técnicas de validação, identificação de valores ausentes, detecção de inconsistências e tratamento de dados durante as próximas etapas do projeto.

Os comandos utilizados estão organizados no arquivo:

- [`sql/08_oportunidades_inconsistencias.sql`]([sql/08_oportunidades_inconsistencias.sql](https://github.com/Juan-Vitor-Amorim/RADAR-Inteligencia-de-Vendas/blob/main/sql/08_oportunidades_inconcistencias.sql))

#### Uso de inteligência artificial

Assim como na complementação das oportunidades, a inteligência artificial foi utilizada como apoio na elaboração do comando SQL responsável pela geração dos 153 registros.

A ferramenta auxiliou na estruturação das consultas e na distribuição das inconsistências, de acordo com as regras estabelecidas para cada motivo de perda.

A execução e a validação foram realizadas no PostgreSQL. Dessa forma, a inteligência artificial participou como ferramenta de apoio ao desenvolvimento, enquanto as decisões sobre os cenários simulados e a conferência dos resultados fizeram parte do processo de construção do projeto.

### 9.6. Resultado final da população

Considerando a geração inicial, a complementação dos motivos comerciais e operacionais e a inclusão dos registros inconsistentes, a tabela `oportunidades_perdidas` passou a conter **15.438 registros**.

| Motivo de perda | Registros finais |
|---|---:|
| Indisponibilidade | 3.163 |
| Quantidade insuficiente | 7.230 |
| Preço | 1.795 |
| Atendimento | 1.500 |
| Fila | 1.750 |
| **Total** | **15.438** |

Com isso, o banco de dados passou a reunir informações suficientes para explorar tanto o desempenho comercial quanto as oportunidades perdidas por problemas de estoque e fatores operacionais.

A base também contém inconsistências intencionais, que serão utilizadas para demonstrar etapas de análise, validação e tratamento de dados nas próximas fases do RADAR.

#### Resumo da base de dados

| Tabela | Registros |
|---|---:|
| Lojas | 20 |
| Categorias | 12 |
| Produtos | 500 |
| Motivos de perda | 5 |
| Vendas | 136.604 |
| Itens de venda | 339.214 |
| Histórico de estoque | 3.650.000 |
| Oportunidades perdidas | 15.438 |

<a href="#Sumário">📖 Voltar ao Sumário</a>

 <a id="ValidacaoDados"></a>
## 🔎 10. Validação da integridade e consistência dos dados

Com a geração e a população do banco de dados concluídas, foi realizada uma etapa de validação para verificar a integridade dos relacionamentos, identificar duplicidades, conferir valores e analisar a consistência das informações.

As verificações foram executadas por meio de consultas SQL diretamente no PostgreSQL, abrangendo:

- Integridade referencial entre as tabelas.
- Identificação de registros duplicados.
- Validação de valores e quantidades.
- Consistência entre vendas e itens de venda.
- Cobertura do histórico de estoque.
- Coerência dos registros de oportunidades perdidas conforme seus motivos.

Os testes estruturais não identificaram registros órfãos, duplicidades nos critérios analisados ou violações dos critérios numéricos básicos. Também foi confirmada a existência de itens para todas as vendas e a cobertura diária do estoque durante todo o período simulado.

Além disso, foram analisadas as oportunidades perdidas, incluindo as 153 inconsistências inseridas intencionalmente na etapa anterior. Esses registros foram mantidos para serem utilizados nos próximos processos de identificação e tratamento de problemas de qualidade dos dados.

**DOCUMENTAÇÃO:** [`docs/04_validação_dos_dados.md`](docs/04_validação_dos_dados.md).

**CONSULTAS SQL:** [`sql/09_validacao_dados.sql`](sql/09_validacao_dados.sql).

<a href="#Sumário">📖 Voltar ao Sumário</a>

<a id="ProximosPassos"></a>
## 👣 11. Próximos passos

1. Validar a integridade e a consistência dos dados gerados;
2. Desenvolver consultas SQL para análise de vendas, estoque e oportunidades perdidas;
3. Realizar o tratamento e a análise dos dados utilizando Python e Pandas;
4. Desenvolver indicadores para acompanhar o desempenho comercial e as oportunidades perdidas;
5. Construir dashboards interativos no Power BI;
6. Documentar os resultados e as recomendações obtidas com as análises.

<a href="#Sumário">📖 Voltar ao Sumário</a>
