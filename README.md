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
<a href="#GeracaoDados">📊 Geração dos dados</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
<a href="#ValidacaoDados">🔎 Validação dos dados</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;

<a href="#AnalisesComSQL"> 🛢️ Análise e consultas SQL</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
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

- [`sql/08_oportunidades_inconsistencias.sql`](sql/08_oportunidades_inconsistencias.sql)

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

**DOCUMENTAÇÃO:** [`docs/04_validacao_dos_dados.md`](docs/04_validacao_dos_dados.md).

**CONSULTAS SQL:** [`sql/09_validacao_dados.sql`](sql/09_validacao_dados.sql).

<a href="#Sumário">📖 Voltar ao Sumário</a>

<a id="AnalisesComSQL"></a>
## 🛢️ 11. Análise exploratória e consultas SQL

Com o banco de dados estruturado, populado e validado, iniciamos a etapa de análise exploratória utilizando SQL.

O objetivo foi explorar as informações disponíveis no PostgreSQL, identificar padrões e extrair indicadores relacionados ao desempenho comercial e às oportunidades perdidas.

As consultas foram organizadas de acordo com os principais eixos de análise definidos para o projeto:

- Desempenho de vendas.
- Desempenho por loja e canal.
- Produtos e categorias mais vendidos.
- Oportunidades perdidas por motivo.
- Valor financeiro potencial das perdas.
- Relação entre estoque e oportunidades perdidas.

---

### Consulta 01 - Visão geral das vendas

```sql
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
```
### Resultado:


| total_vendas | unidades_vendidas | faturamento_total | ticket_medio
|:---:|:---:|:---:|:---:|
|136604	| 1005176 | 74689625.27	| 546.76


#### O que já conseguimos observar?

- Foram realizadas 136.604 vendas no período.
- Foram comercializadas pouco mais de 1 milhão de unidades.
- Cada venda levou, em média, aproximadamente 7,36 unidades.
- O faturamento simulado ultrapassou R$ 74,6 milhões.
- o ticket médio foi de R$ 546,76.

---

### Consulta 02 - Desempenho mensal

```sql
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
```
### Resultado:


| Mês | Total de vendas | Unidades vendidas | Faturamento | Ticket médio |
| :--- | :---: | :---: | :---: | :---: |
| Janeiro | 11.624 | 84.688 | R$ 6.282.209,39 | R$ 540,45 |
| Fevereiro | 10.534 | 77.048 | R$ 5.722.960,19 | R$ 543,28 |
| Março | 11.706 | 86.668 | R$ 6.418.363,08 | R$ 548,30 |
| Abril | 11.386 | 83.827 | R$ 6.272.948,74 | R$ 550,94 |
| Maio | 11.613 | 85.503 | R$ 6.347.533,86 | R$ 546,59 |
| Junho | 11.197 | 82.558 | R$ 6.126.547,30 | R$ 547,16 |
| Julho | 11.709 | 86.614 | R$ 6.413.451,80 | R$ 547,74 |
| Agosto | 11.435 | 84.308 | R$ 6.308.323,93 | R$ 551,67 |
| Setembro | 11.042 | 81.763 | R$ 6.070.156,33 | R$ 549,73 |
| Outubro | 11.415 | 83.938 | R$ 6.193.028,04 | R$ 542,53 |
| Novembro | 11.275 | 82.960 | R$ 6.183.614,82 | R$ 548,44 |
| Dezembro | 11.668 | 85.301 | R$ 6.350.487,79 | R$ 544,27 |


#### Destaques dos resultados:

| Indicador | Mês | Resultado |
|:---|:---|:---:|
| Maior faturamento | Março | R$ 6,42 milhões |
| Menor faturamento | Fevereiro | R$ 5,72 milhões |
| Maior ticket médio | Agosto | R$ 551,67 |
| Menor ticket médio | Janeiro | R$ 540,45 |

---

### Consulta 03 - Faturamento por loja

```sql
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
```

### Resultado:


| Loja | Faturamento (R$ mi) |
| :--- | :---: |
| Sorocaba | 4.655 |
| Itaquera | 4.649 |
| Santana | 4.409 |
| Santo Amaro | 4.322 |
| Osasco | 4.242 |
| Jardim Miriam | 4.225 |
| Campinas | 4.053 |
| Diadema | 3.980 |
| São Bernardo | 3.871 |
| Lapa | 3.831 |
| Pinheiros | 3.568 |
| Tatuapé | 3.485 |
| Guarulhos | 3.436 |
| Santos | 3.350 |
| Santo André | 3.336 |
| Mooca | 3.154 |
| Campo Limpo | 3.077 |
| Vila Mariana | 3.072 |
| São Caetano | 3.056 |
| Ribeirão Preto | 2.918 |


#### Destaques por Loja:

| Indicador | Loja | Faturamento | Vendas | Ticket Médio
|---|---|---|---:|---:|
| Maior faturamento | Sorocaba Centro | R$ 4.655.395,87 | 8.513 | R$ 546,86
| Maior Volume de Vendas | Itaquera | R$ 4.648.501,96 | 8.647 | R$ 537,59
| Maior ticket médio | São Caetano Centro | R$ 3.055.886,84 | 5.438 | R$ 561,95
| Menor Faturamento | Ribeirão Preto Centro | R$ 2.918.489,22 | 5.369 | R$ 543.58

---

### Consulta 04 - Desempenho por categoria

```sql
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
```
### Resultado:

| Categoria | Total de vendas | Unidades vendidas | Faturamento | Ticket médio |
| :--- | :---: | :---: | :---: | :---: |
| Medicamentos | 85.583 | 360.560 | R$ 27.575.873,36 | R$ 322,21 |
| Dermocosméticos | 24.826 | 79.719 | R$ 9.999.083,94 | R$ 402,77 |
| Beleza e cuidados | 27.273 | 88.189 | R$ 9.021.969,37 | R$ 330,80 |
| Vitaminas e suplementos | 22.403 | 70.524 | R$ 6.683.542,52 | R$ 298,33 |
| Higiene pessoal | 42.795 | 146.523 | R$ 6.083.958,23 | R$ 142,17 |
| Perfumaria | 17.005 | 52.765 | R$ 4.823.518,40 | R$ 283,65 |
| Bebê e infantil | 21.088 | 66.671 | R$ 3.877.158,38 | R$ 183,86 |
| Ortopedia e mobilidade | 6.274 | 18.714 | R$ 2.138.534,30 | R$ 340,86 |
| Cuidados bucais | 15.734 | 48.920 | R$ 1.521.812,84 | R$ 96,72 |
| Cuidados com a saúde | 7.755 | 23.454 | R$ 1.400.259,00 | R$ 180,56 |
| Primeiros socorros | 10.353 | 31.607 | R$ 1.070.882,40 | R$ 103,44 |
| Conveniência | 5.871 | 17.530 | R$ 493.032,53 | R$ 83,98 |

#### O que podemos interpretar?
1. Medicamentos lidera com folga: faturou aproximadamente R$ 27,58 milhões, quase 2,76 vezes o faturamento de Dermocosméticos, segunda colocada.
2. Dermocosméticos tem um ticket elevado: R$ 402,77 por venda que incluiu essa categoria. É o segundo maior ticket médio.
3. Ortopedia e mobilidade tem o maior ticket médio: apesar de participar de menos vendas, apresenta R$ 340,86 por venda com essa categoria.
4. Conveniência tem o menor faturamento: R$ 493 mil e ticket médio de R$ 83,98.
Uma observação importante sobre ticket_medio: ele representa o faturamento da categoria dividido pelas vendas que incluíram pelo menos um produto dela. Uma mesma venda pode aparecer em várias categorias. Portanto, não devemos somar os tickets médios das categorias nem interpretá-los como o ticket médio geral da loja.

---

### Consulta 05 - Desempenho por canal de venda

```sql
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
```
### Resultado:

| Canal | Total de vendas | Unidades vendidas | Faturamento | Ticket médio |
| :--- | :---: | :---: | :---: | :---: |
| Loja física | 102.451 | 752.930 | R$ 55.978.316,82 | R$ 546,39 |
| E-commerce | 20.465 | 151.047 | R$ 11.201.573,30 | R$ 547,35 |
| Aplicativo | 13.688 | 101.199 | R$ 7.509.735,15 | R$ 548,64 |

#### Destaques:
- Loja física: representa aproximadamente 74,95% do faturamento total.
- E-commerce: representa aproximadamente 15% do faturamento.
- Aplicativo: representa aproximadamente 10,05% do faturamento.
- Maior ticket médio: Aplicativo, com R$ 548,64.
- Menor ticket médio: Loja física, com R$ 546,39.
O ponto mais interessante é que, apesar da enorme diferença no volume de vendas, os tickets médios são muito próximos.

---

### Consulta 06 - Análise dos motivos de oportunidades perdidas

``` sql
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
```

### Resultado:

| Motivo | Ocorrências | Lojas afetadas | Receita estimada perdida | Ticket médio perdido |
| :--- | :---: | :---: | :---: | :---: |
| Atendimento | 1.500 | 20 | — | — |
| Fila | 1.750 | 20 | — | — |
| Quantidade insuficiente | 7.230 | 20 | R$ 922.694,96 | R$ 128,15 |
| Indisponibilidade | 3.163 | 20 | R$ 722.568,50 | R$ 228,44 |
| Preço | 1.795 | 20 | R$ 133.065,43 | R$ 75,39 |

#### Principais observações
- Quantidade insuficiente lidera em volume e valor potencial estimado.
- Indisponibilidade tem menos ocorrências, mas apresenta o maior valor médio por oportunidade: R$ 228,44.
- Preço apresenta o menor valor médio: R$ 75,39.
- Atendimento e Fila não possuem valor estimado, conforme a lógica de preenchimento da base.
Somando apenas os motivos com valores registrados, temos R$ 1.778.328,89 em valor potencial estimado.

---

### Consulta 07 - Ranking geral das lojas

``` SQL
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
```
### Resumo

| Indicador | Loja | Resultado |
| :--- | :--- | :---: |
| **Mais ocorrências** | Itaquera | 902 |
| **Menos ocorrências** | Campo Limpo | 640 |
| **Maior valor potencial** | Sorocaba Centro | R$ 112.391,44 |
| **Menor valor potencial** | Campo Limpo | R$ 67.144,78 |
| **Maior valor médio** | Osasco Centro | R$ 156,69 |
| **Menor valor médio** | Mooca | R$ 138,03 |

#### 1. Interpretação
Itaquera lidera em quantidade de ocorrências, com 902 registros, mas Sorocaba Centro apresenta o maior valor potencial, mesmo tendo 22 ocorrências a menos.

Isso acontece porque o valor médio estimado das oportunidades varia entre as lojas.

Outro destaque é Osasco Centro: possui o quarto maior volume de ocorrências, mas apresenta o maior valor médio por oportunidade, R$ 156,69.

#### 2. Um cuidado importante com essa análise
As lojas possuem volumes diferentes de vendas. Por isso, comparar somente a quantidade absoluta de oportunidades perdidas pode ser enganoso.

Uma loja com mais atendimentos naturalmente pode registrar mais ocorrências.

Uma análise interessante seria calcular a relação entre oportunidades perdidas e vendas realizadas por loja. Assim, teríamos uma visão proporcional, e não apenas números absolutos.

---

### Consulta 08 - Relação entre estoque e oportunidades perdidas

``` sql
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
```

### Resultado

| Situação do estoque | Ocorrências | Unidades perdidas | Valor potencial perdido |
| :--- | :---: | :---: | :---: |
| Estoque disponível | 9.037 | 14.078 | R$ 1.057.387,17 |
| Estoque não informado | 3.280 | 75 | R$ 5.219,51 |
| Estoque zerado | 3.121 | 9.443 | R$ 715.722,21 |

#### Principal observação
58,5% das oportunidades ocorreram com estoque disponível. Isso pode estar relacionado a situações em que a quantidade disponível não atendia à demanda ou a perdas por preço.

Já os casos de estoque zerado representam aproximadamente 40,3% do valor potencial total.

Os 3.280 registros sem estoque informado também merecem atenção: isso não significa necessariamente estoque desconhecido na operação, mas ausência desse dado no registro.

---

### **Principais resultados**

As consultas apresentadas nesta seção representam os principais indicadores e resultados obtidos durante a análise exploratória.

Entre os destaques, estão:

- **Vendas:** 136.604 registros e faturamento  de R$ 74.689.625,27.

- **Produtos:** Medicamentos apresentou o maior faturamento entre as categorias, com R$ 27.575.873,36.

- **Lojas:** Sorocaba Centro liderou o faturamento anual, com R$ 4.655.395,87.

- **Oportunidades perdidas:** foram identificadas 15.438 ocorrências.

- **Valor potencial:** R$ 1.778.328,89 em oportunidades com estimativa financeira disponível.

- **Estoque:** 58,5% das oportunidades foram registradas com estoque disponível.

### **Consultas e documentação complementar**

Além das consultas principais apresentadas aqui, foram desenvolvidas outras consultas para aprofundar algumas análises, como comparações mensais, desempenho detalhado por loja e canal e distribuição das oportunidades perdidas.

Essas consultas complementares, seus resultados e respectivas interpretações estão disponíveis na documentação da etapa e no arquivo SQL:

**DOCUMENTAÇÃO:** [`docs/05_analise_com_sql.md`](docs/05_analise_com_sql.md).

**CONSULTAS SQL:** [`sql/10_analise_exploratoria.sql`](sql/10_analise_exploratoria.sql)

<a href="#Sumário">📖 Voltar ao Sumário</a>

<a id="ProximosPassos"></a>
## 👣 12. Próximos passos

1. Realizar o tratamento e a análise dos dados utilizando Python e Pandas;
2. Desenvolver indicadores para acompanhar o desempenho comercial e as oportunidades perdidas;
3. Construir dashboards interativos no Power BI;
4. Documentar os resultados e as recomendações obtidas com as análises.

<a href="#Sumário">📖 Voltar ao Sumário</a>
