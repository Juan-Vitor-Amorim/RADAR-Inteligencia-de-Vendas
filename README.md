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
<a href="#Objetivos">🎯 Objetivos</a>

<a href="#Tecnologias">🚀 Tecnologias</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
<a href="#Escopo">📁 Escopo</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
<a href="#Resultados">🏆 Resultados esperados</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
<a href="#BancoDeDados">🗄️ Banco de dados</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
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

O projeto utilizará uma base de dados fictícia, construída para simular a operação de uma rede de varejo.

- **20 lojas fictícias**
- **500 produtos**
- **12 meses de dados**
- Registros de vendas e itens vendidos.
- Histórico de estoque.
- Registro de oportunidades perdidas e seus respectivos motivos.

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

O banco será relacional e desenvolvido no PostgreSQL. Sua estrutura foi planejada para organizar as informações de maneira consistente, estabelecer relacionamentos entre os dados e permitir consultas analíticas posteriormente.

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

<img width="1014" height="585" alt="image" src="https://github.com/user-attachments/assets/adf9ec39-a9ff-46bf-a018-014ee9a83cdc" />

**VEJA MAIS EM:** [docs/modelo_conceitual.pdf](https://github.com/Juan-Vitor-Amorim/RADAR-Inteligencia-de-Vendas/blob/main/docs/Conceptual%20model%20-%20BRMW.pdf) e [docs/modelagem_conceitual.md](https://github.com/Juan-Vitor-Amorim/RADAR-Inteligencia-de-Vendas/blob/main/docs/modelagem_conceitual.md).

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

<img width="735" height="688" alt="image" src="https://github.com/user-attachments/assets/1a342477-7823-45ff-b52d-71067bd9052f" />

**VEJA MAIS EM:** [docs/modelo_logico.pdf](https://github.com/Juan-Vitor-Amorim/RADAR-Inteligencia-de-Vendas/blob/main/docs/Logic%20model%20-%20BRMW.pdf) e [docs/modelagem_logica.md](https://github.com/Juan-Vitor-Amorim/RADAR-Inteligencia-de-Vendas/blob/main/docs/modelagem_logica.md).

### 8.3. Modelagem física

Com o modelo lógico definido, a próxima etapa foi implementar a estrutura do banco de dados no **PostgreSQL**.

Foram criadas as oito tabelas, seus relacionamentos, chaves primárias e estrangeiras, além das restrições e regras de integridade necessárias para manter a consistência dos dados.

### ```Exemplo de criação da tabela `oportunidades_perdidas`:```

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

A criação das oito tabelas foi concluída e confirmada por meio de uma consulta ao catálogo do PostgreSQL, desenvolvida com auxílio de IA.

### ```Querry:```
```sql
SELECT
    c.table_name AS tabela,
    c.column_name AS coluna,
    c.data_type AS tipo,
    c.is_nullable AS nulo,
    CASE
        WHEN pk.column_name IS NOT NULL THEN 'PK'
        WHEN fk.column_name IS NOT NULL THEN 'FK'
        ELSE '-'
    END AS chave
FROM information_schema.columns c

LEFT JOIN information_schema.key_column_usage pk
    ON c.table_schema = pk.table_schema
    AND c.table_name = pk.table_name
    AND c.column_name = pk.column_name

LEFT JOIN information_schema.key_column_usage fk
    ON c.table_schema = fk.table_schema
    AND c.table_name = fk.table_name
    AND c.column_name = fk.column_name

WHERE c.table_schema = 'public'
ORDER BY c.table_name, c.ordinal_position;
```

O resultado dessa etapa é a estrutura física do banco de dados, pronta para receber os dados que serão utilizados nas análises:

### Dicionário de Dados

| Tabela | Coluna | Tipo de Dado | Nulo? | Chave |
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

### 8.4. Estrutura final do banco de dados (`Projeto_Radar`)
#### Diagrama Entidade-Relacionamento (DER):

[![](https://mermaid.ink/img/pako:eNqlVV1P2zAU_SuWnwsqHR9t3iqabdkG6drAw1TJsuJL6hH7BtvJgNL_PqUp0ICBAnlI5PuV43PPtRc0RQE0oGBGkmeGq5kmhJDjYRJ-iyfRcEoWjaV-pHaQgSFSkPHPR3M654anDgyruLmROiMaFTT-ZfP5Hk2TeBIdxyycJvHvs3CLso9mluNfTr56fPayZIVBUTps-QV3UL_485QrJxhYh1dlG2KUhKdTdh6ejobvA1eBFu9DtwHl0ahLBUampDCQYgvZr_jHp_vg96dScOGLIGAdF20YJ3ESncdTNg4nW1G0hSzicTxJzk6j0XAUNoWj0VZb3aBfoZOVn1-fcpxU9d5Uwf5JN8fSsdrCblE3gmFzNPxDrWQFaAHawXPvWm9MSFuglhXkz_te8RxNrUypnjI_nsSjsyT2EmMvy3eJYIOblDvI0Mg2QR4dbprT0ro2utXIfFCftvx0Z3xN9iida557purubmcHF57zKSAFWlvKJx14JV6hlu4B4pqVdfzm4fJ65XZkfbZIgQzUk2hsol8YoICArjCvwDe5d2-kpjm3Vl7IlHuIejHLQCatu9_9xv2xRvqA_I0frHmrC_Jc3nLaoZmRggbOlNChCozi9ZKu9Dajbg4KZjQgM2pAlNc7KeZoZnSml7RDC67_IKr7bINlNqfBBc8trJw0WNBrGvQO9nYP-91B92Cv19sf9AeHHXpDg_0vu93B0aDX7Q96_b3Do2WH3q6qdXf7RwcdCqJu-Elzg64u0uV_R9g9aQ?type=png)](https://mermaid.live/edit#pako:eNqtVdtS2zAQ_RWNngMTUi6J3zLEbd0WnCaGh45nNBprcVQsrZFktxDy7x3nUlyilNDiB4-tvejo7NnVnGYogAYUzEjy3HCVmlQTQsj5MAk_xJNoOCXzzVrzSO0gB0OkIOPPbUM244ZnDgyrubmXOicaFWw8FpuPj9E0iSfReczCaRJ_vQr3TP9kYAV-5-S912pvK1YaFJXDZx6CO2he3Bd25wQD6_Cu2gYcJeHllF2Hl6Ph66HWoMXrsbZgtZd1pcDIjJQGMtzC-SX-9Ea18ntkUnDh9yFgHRfbkC7iJLqOp2wcTvYmb08ZxeN4klxdRqPhKFxtEI32Pn6rQAqdrHfx79eak6o5ryrZD-lmWDnWrLAH1CuBsRka_s8FZyVoAdqBz77WKBPSlqhlDYVPHzUv0DR6lspXlfEkHl0l8Q6y7G31arG0-Mq4gxyNfE6aV7ttQ1ZZt4112Xb_oWpbvUnl_ELw9AjXvNjRmY-PBwc498y_gJRobSW36vOXCIVauhbYNU_riPbIein7n77NvJICGagtf1z572i8gICusajB3_uPLwRnBbdW3siMe0nbGWcgl9Y98dC6tdZ4f-N_cZM1h01SXsgHTjs0N1LQwJkKOlSBUbz5pfMmOKVuBgpSGpCUGhDVz4MMCzQpTfWCdmjJ9TdEtYk2WOUzGtzwwsLSSIM5_UmD3snR4Wm_O-ieHPV6x4P-4LRD72lw_O6wOzgb9Lr9Qa9_dHq26NCHZbbuYf_spENBNOW_WN3dyyt88QsE8W5_)

**VEJA MAIS EM:** [docs/modelo_fisico.sql](https://github.com/Juan-Vitor-Amorim/RADAR-Inteligencia-de-Vendas/blob/main/docs/modelo_fisico.sql) e [docs/modelagem_fisica.md](https://github.com/Juan-Vitor-Amorim/RADAR-Inteligencia-de-Vendas/blob/main/docs/modelagem_fisica.md).

<a href="#Sumário">📖 Voltar ao Sumário</a>

<a id="ProximosPassos"></a>
## 👣 9. Próximos passos

1. Gerar e inserir dados fictícios para lojas, produtos, vendas, histórico de estoque e oportunidades perdidas;
2. Validar a integridade e a consistência dos dados;
3. Desenvolver consultas SQL para análise de vendas, estoque e oportunidades perdidas;
4. Realizar o tratamento e a análise dos dados utilizando Python e Pandas;
5. Desenvolver indicadores para acompanhar o desempenho comercial e as oportunidades perdidas;
6. Construir dashboards interativos no Power BI.

<a href="#Sumário">📖 Voltar ao Sumário</a>
