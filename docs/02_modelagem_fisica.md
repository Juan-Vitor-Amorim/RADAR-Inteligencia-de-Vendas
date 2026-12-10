# RADAR — Documentação da Modelagem Física

**Projeto:** RADAR — Inteligência de Vendas e Oportunidades Perdidas

**Autor:** Juan Vitor Amorim

**Etapa:** Modelagem física

**SGBD:** PostgreSQL

## 1. Objetivo

A modelagem física consiste na implementação do modelo lógico em um Sistema Gerenciador de Banco de Dados (SGBD). Nesta etapa, foram definidos os tipos de dados, as chaves primárias e estrangeiras, as restrições de integridade e as demais regras necessárias para a criação das tabelas.

O banco de dados do projeto RADAR foi implementado no **PostgreSQL**, utilizando SQL.

## 2. Estrutura do banco de dados

O banco de dados é composto por oito tabelas:

| Tabela | Descrição |
|---|---|
| `lojas` | Armazena os dados das lojas da rede. |
| `categorias` | Armazena as categorias dos produtos. |
| `produtos` | Armazena os dados dos produtos comercializados. |
| `vendas` | Registra as vendas realizadas nas lojas. |
| `itens_venda` | Armazena os produtos e as respectivas quantidades e preços de cada venda. |
| `historico_estoque` | Registra a quantidade disponível de cada produto por loja e data. |
| `motivos_perda` | Armazena os motivos associados às oportunidades perdidas. |
| `oportunidades_perdidas` | Registra as oportunidades de venda que não foram concretizadas e suas informações. |

## 3. Implementação das tabelas

### 3.1. LOJAS

Armazena as informações de identificação e localização das lojas.

| Campo | Tipo | Restrições |
|---|---|---|
| `id` | INT | PK, IDENTITY |
| `nome` | VARCHAR(150) | NOT NULL, UNIQUE |
| `cidade` | VARCHAR(100) | NOT NULL |
| `estado` | CHAR(2) | NOT NULL |

### 3.2. CATEGORIAS

Armazena as categorias utilizadas para classificar os produtos.

| Campo | Tipo | Restrições |
|---|---|---|
| `id` | INT | PK, IDENTITY |
| `nome` | VARCHAR(100) | NOT NULL, UNIQUE |

### 3.3. PRODUTOS

Armazena as informações dos produtos, incluindo sua identificação, categoria, preço e custo.

| Campo | Tipo | Restrições |
|---|---|---|
| `sku` | INT | PK |
| `nome` | VARCHAR(150) | NOT NULL, UNIQUE |
| `id_categoria` | INT | FK, NULL |
| `preco` | NUMERIC(12,2) | NOT NULL, CHECK (preco > 0) |
| `custo` | NUMERIC(12,2) | NOT NULL, CHECK (custo >= 0) |

A chave estrangeira `id_categoria` referencia a tabela `categorias`.

### 3.4. VENDAS

Registra as vendas realizadas, identificando a loja, o momento da operação e o canal utilizado.

| Campo | Tipo | Restrições |
|---|---|---|
| `id` | INT | PK, IDENTITY |
| `nsu` | VARCHAR(30) | NOT NULL, UNIQUE |
| `data_hora` | TIMESTAMP | NOT NULL |
| `id_loja` | INT | FK, NOT NULL |
| `canal` | VARCHAR(50) | NOT NULL |

A chave estrangeira `id_loja` referencia a tabela `lojas`.

### 3.5. ITENS_VENDA

Armazena os produtos que compõem cada venda, incluindo quantidade e preço praticado na operação.

| Campo | Tipo | Restrições |
|---|---|---|
| `id` | INT | PK, IDENTITY |
| `id_venda` | INT | FK, NOT NULL |
| `sku_produto` | INT | FK, NOT NULL |
| `qtd` | INT | NOT NULL, CHECK (qtd > 0) |
| `preco` | NUMERIC(12,2) | NOT NULL, CHECK (preco > 0) |

As chaves estrangeiras referenciam as tabelas `vendas` e `produtos`.

### 3.6. HISTORICO_ESTOQUE

Registra a quantidade disponível de cada produto em determinada loja e data.

| Campo | Tipo | Restrições |
|---|---|---|
| `id` | INT | PK, IDENTITY |
| `id_loja` | INT | FK, NOT NULL |
| `sku_produto` | INT | FK, NOT NULL |
| `data` | DATE | NOT NULL |
| `qtd_estoque` | INT | NOT NULL, CHECK (qtd_estoque >= 0) |

As chaves estrangeiras referenciam as tabelas `lojas` e `produtos`.

Foi definida uma restrição UNIQUE composta pelos campos `id_loja`, `sku_produto` e `data`, impedindo registros duplicados para o mesmo produto, loja e dia.

### 3.7. MOTIVOS_PERDA

Armazena os motivos utilizados para classificar as oportunidades de venda perdidas.

| Campo | Tipo | Restrições |
|---|---|---|
| `id` | INT | PK, IDENTITY |
| `nome` | VARCHAR(150) | NOT NULL, UNIQUE |

### 3.8. OPORTUNIDADES_PERDIDAS

Registra as oportunidades de venda que não foram concretizadas, permitindo analisar os motivos e as condições relacionadas a cada ocorrência.

| Campo | Tipo | Restrições |
|---|---|---|
| `id` | INT | PK, IDENTITY |
| `id_motivo` | INT | FK, NOT NULL |
| `id_loja` | INT | FK, NOT NULL |
| `data_hora` | TIMESTAMP | NOT NULL |
| `sku_produto` | INT | FK, NULL |
| `qtd_pendente` | INT | CHECK (qtd_pendente > 0), NULL |
| `estoque_disponivel` | INT | CHECK (estoque_disponivel >= 0), NULL |
| `valor_estimado` | NUMERIC(12,2) | CHECK (valor_estimado >= 0), NULL |

As chaves estrangeiras referenciam as tabelas `motivos_perda`, `lojas` e `produtos`.

Os campos relacionados ao produto e às quantidades permitem valores nulos porque nem toda oportunidade perdida necessariamente possui essas informações. Por exemplo, uma ocorrência relacionada à fila de atendimento pode não estar vinculada a um produto específico.

## 4. Chaves e relacionamentos

As chaves primárias identificam exclusivamente os registros de cada tabela. As chaves estrangeiras estabelecem os relacionamentos entre as entidades e garantem que os registros relacionados existam.

Os relacionamentos implementados são:

| Tabela de origem | Campo | Tabela de destino |
|---|---|---|
| `produtos` | `id_categoria` | `categorias` |
| `vendas` | `id_loja` | `lojas` |
| `itens_venda` | `id_venda` | `vendas` |
| `itens_venda` | `sku_produto` | `produtos` |
| `historico_estoque` | `id_loja` | `lojas` |
| `historico_estoque` | `sku_produto` | `produtos` |
| `oportunidades_perdidas` | `id_motivo` | `motivos_perda` |
| `oportunidades_perdidas` | `id_loja` | `lojas` |
| `oportunidades_perdidas` | `sku_produto` | `produtos` |

## 5. Restrições de integridade

Foram utilizadas diferentes restrições para preservar a consistência dos dados:

- **PRIMARY KEY:** identifica exclusivamente cada registro.
- **FOREIGN KEY:** garante a integridade dos relacionamentos entre as tabelas.
- **NOT NULL:** impede a ausência de valores em campos obrigatórios.
- **UNIQUE:** impede valores duplicados nos campos definidos como únicos.
- **CHECK:** valida condições específicas antes de permitir a inserção ou atualização de registros.
- **IDENTITY:** gera automaticamente os identificadores das tabelas que utilizam chaves primárias sequenciais.

Também foram definidas as seguintes regras de unicidade:

- Nome das lojas.
- Nome das categorias.
- Nome dos produtos.
- Nome dos motivos de perda.
- NSU das vendas.
- Combinação de loja, produto e data no histórico de estoque.

## 6. Nulabilidade dos campos

A nulabilidade foi definida de acordo com a necessidade de cada informação.

Alguns campos permitem valores nulos quando seu preenchimento não é obrigatório para todas as ocorrências.

Exemplos:

- `produtos.id_categoria`: permite cadastrar um produto sem categoria associada.
- `oportunidades_perdidas.sku_produto`: permite registrar ocorrências que não estejam relacionadas a um produto específico.
- `oportunidades_perdidas.qtd_pendente`: permite registrar ocorrências sem uma quantidade pendente definida.
- `oportunidades_perdidas.estoque_disponivel`: permite registrar ocorrências sem informação de estoque.
- `oportunidades_perdidas.valor_estimado`: permite registrar ocorrências sem uma estimativa financeira.

As restrições CHECK também permitem valores nulos, pois validam os valores quando eles são informados.

## 7. Decisões técnicas

Durante a implementação, algumas decisões foram tomadas para atender às necessidades do projeto:

**7.1. Identificadores automáticos**

As tabelas que possuem identificadores sequenciais utilizam `GENERATED ALWAYS AS IDENTITY`, recurso do PostgreSQL para gerar valores automaticamente.

**7.2. Identificação dos produtos**

O campo `sku` foi definido como chave primária do tipo INT, considerando que os códigos utilizados no contexto do projeto são numéricos.

**7.3. Registro dos preços**

Os campos `preco` e `custo` utilizam NUMERIC(12,2), permitindo armazenar valores monetários com duas casas decimais.

Na tabela `itens_venda`, o preço também é armazenado individualmente para preservar o valor praticado no momento da venda, independentemente de alterações posteriores no cadastro do produto.

**7.4. Histórico de estoque**

A restrição UNIQUE composta impede que exista mais de um registro para a mesma combinação de loja, produto e data.

**7.5. Oportunidades perdidas**

O campo `valor_estimado` representa uma estimativa do valor associado à oportunidade no momento do registro. Dessa forma, seu valor não depende de uma consulta posterior ao preço atual do produto.

**7.6. Validação das vendas**

A estrutura garante que cada item de venda esteja associado a uma venda existente. Entretanto, a existência de pelo menos um item para cada venda deverá ser validada durante a geração ou importação dos dados.

## 8. Status da modelagem física

A modelagem física foi implementada no PostgreSQL e, com o auxílio de IA, a criação das oito tabelas foi confirmada por meio de uma consulta ao catálogo do banco de dados.

Com isso, as etapas de modelagem conceitual, lógica e física estão concluídas.

**Próximas etapas do projeto:**

- Gerar e inserir os dados fictícios.
- Validar a consistência e a integridade dos dados.
- Realizar consultas SQL para análise das informações.
- Utilizar Python e Pandas para exploração e tratamento dos dados.
- Desenvolver indicadores e visualizações no Power BI.
