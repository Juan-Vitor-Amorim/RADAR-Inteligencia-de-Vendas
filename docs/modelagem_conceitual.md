# RADAR — Documentação da Modelagem Conceitual

**Projeto:** RADAR — Inteligência de Vendas e Oportunidades Perdidas

**Autor**: Juan Vitor Amorim

**Etapa:** Modelagem Conceitual

**Ferramenta de modelagem:** brModelo

## 1. Introdução

Este documento apresenta a modelagem conceitual do banco de dados do projeto RADAR — Inteligência de Vendas e Oportunidades Perdidas.

O modelo tem como objetivo representar as principais entidades envolvidas nas operações comerciais de uma rede fictícia de varejo, estabelecendo seus atributos, relacionamentos e respectivas regras de negócio.

A modelagem foi desenvolvida utilizando o modelo entidade-relacionamento (MER), com representação gráfica por meio do brModelo.

## 2. Entidades

O modelo conceitual é composto por oito entidades.

### 2.1. LOJAS

Representa as unidades comerciais da rede de varejo.

**Atributos:**
- `id`: identificador da loja (chave primária).
- `nome`: nome da unidade.
- `cidade`: cidade onde a loja está localizada.
- `estado`: estado onde a loja está localizada.

### 2.2. CATEGORIAS

Representa as categorias utilizadas para classificar os produtos comercializados.

**Atributos:**
- `id`: identificador da categoria (chave primária).
- `nome`: nome da categoria.

### 2.3. PRODUTOS

Representa os produtos disponíveis no catálogo da empresa.

**Atributos:**
- `sku`: identificador do produto (chave primária).
- `nome`: nome do produto.
- `preco`: preço de venda do produto.
- `custo`: custo de aquisição do produto.

### 2.4. VENDAS

Representa as operações comerciais efetivamente realizadas pelas lojas.

**Atributos:**
- `nsu`: identificador da venda (chave primária).
- `data_hora`: data e horário em que a venda ocorreu.
- `canal`: canal pelo qual a venda foi realizada.

### 2.5. ITENS_VENDA

Representa os produtos e suas respectivas quantidades dentro de cada venda.

Sua existência permite que uma única venda contenha diferentes produtos, mantendo o detalhamento individual de cada item comercializado.

**Atributos:**
- `id`: identificador do item da venda (chave primária).
- `preco`: preço registrado para o item.
- `qtd`: quantidade comercializada.

### 2.6. HISTORICO_ESTOQUE

Armazena registros históricos da quantidade disponível de cada produto em determinada loja.

Permite acompanhar a disponibilidade dos produtos ao longo do tempo e apoiar análises relacionadas a problemas de estoque.

**Atributos:**
- `id`: identificador do registro (chave primária).
- `data`: data de referência do registro.
- `qtd_estoque`: quantidade disponível em estoque.

### 2.7. MOTIVOS_PERDA

Representa os motivos padronizados que explicam por que uma oportunidade de venda não foi convertida.

**Atributos:**
- `id`: identificador do motivo (chave primária).
- `nome`: descrição do motivo da perda.

### 2.8. OPORTUNIDADES_PERDIDAS

Representa as oportunidades comerciais em que um produto procurado não foi vendido.

Para este projeto, foi definido que cada oportunidade perdida corresponde a um único produto, permitindo analisar individualmente as ocorrências por produto, categoria e loja.

**Atributos:**
- `id`: identificador da oportunidade (chave primária).
- `data_hora`: data e horário da ocorrência.
- `valor_estimado`: valor potencial estimado da oportunidade.
- `qtd_solicitada`: quantidade solicitada pelo cliente.
- `estoque_disponivel`: quantidade disponível no momento da ocorrência.
- `quantidade_recuperada`: quantidade posteriormente recuperada.

## 3. Relacionamentos e cardinalidades

O modelo estabelece nove relacionamentos entre as entidades.

As cardinalidades são interpretadas conforme a notação utilizada pelo brModelo, considerando que a cardinalidade posicionada próxima de uma entidade representa a participação da entidade oposta no relacionamento.

### 3.1. LOJAS — REALIZA — VENDAS

Uma loja pode realizar nenhuma ou várias vendas ao longo de sua operação.

Cada venda deve estar vinculada obrigatoriamente a uma única loja.

**Cardinalidades:**
- LOJAS: (1,1)
- VENDAS: (0,N)

### 3.2. LOJAS — REGISTRA — OPORTUNIDADES_PERDIDAS

Uma loja pode registrar nenhuma ou várias oportunidades perdidas.

Cada oportunidade perdida deve estar associada a uma única loja.

**Cardinalidades:**
- LOJAS: (1,1)
- OPORTUNIDADES_PERDIDAS: (0,N)

### 3.3. LOJAS — POSSUI — HISTORICO_ESTOQUE

Uma loja pode possuir nenhum ou vários registros históricos de estoque.

Cada registro histórico pertence obrigatoriamente a uma única loja.

**Cardinalidades:**
- LOJAS: (1,1)
- HISTORICO_ESTOQUE: (0,N)

### 3.4. PRODUTOS — MONITORA — HISTORICO_ESTOQUE

Um produto deve possuir um ou vários registros históricos de estoque.

Cada registro histórico corresponde obrigatoriamente a um único produto.

**Cardinalidades:**
- PRODUTOS: (1,N)
- HISTORICO_ESTOQUE: (1,1)

### 3.5. CATEGORIAS — CLASSIFICA — PRODUTOS

Uma categoria pode classificar nenhum ou vários produtos.

Cada produto deve pertencer obrigatoriamente a uma única categoria.

**Cardinalidades:**
- CATEGORIAS: (1,1)
- PRODUTOS: (0,N)

### 3.6. VENDAS — POSSUI — ITENS_VENDA

Uma venda deve possuir um ou vários itens.

Cada item de venda pertence obrigatoriamente a uma única venda.

**Cardinalidades:**
- VENDAS: (1,1)
- ITENS_VENDA: (1,N)

### 3.7. PRODUTOS — VENDIDO_EM — ITENS_VENDA

Um produto pode aparecer em nenhum ou vários itens de venda.

Cada item de venda deve estar associado obrigatoriamente a um único produto.

**Cardinalidades:**
- PRODUTOS: (1,1)
- ITENS_VENDA: (0,N)

### 3.8. PRODUTOS — ENVOLVE — OPORTUNIDADES_PERDIDAS

Um produto pode estar associado a nenhuma ou várias oportunidades perdidas.

Cada oportunidade perdida deve envolver obrigatoriamente um único produto.

**Cardinalidades:**
- PRODUTOS: (1,1)
- OPORTUNIDADES_PERDIDAS: (0,N)

### 3.9. MOTIVOS_PERDA — CLASSIFICA — OPORTUNIDADES_PERDIDAS

Um motivo de perda pode classificar nenhuma ou várias oportunidades perdidas.

Cada oportunidade perdida deve possuir obrigatoriamente um único motivo principal.

**Cardinalidades:**
- MOTIVOS_PERDA: (1,1)
- OPORTUNIDADES_PERDIDAS: (0,N)

## 4. Regras de negócio

A modelagem considera as seguintes regras:

1. Cada loja possui um identificador único.
2. Cada venda está vinculada a uma única loja.
3. Uma venda concluída deve possuir pelo menos um item.
4. Cada item de venda corresponde a um único produto.
5. Cada produto pertence a uma única categoria.
6. Cada produto possui um identificador único (SKU).
7. O histórico de estoque registra a disponibilidade dos produtos por loja e data.
8. Cada registro histórico de estoque está associado a uma única loja e a um único produto.
9. Cada oportunidade perdida está vinculada a uma loja, um produto e um motivo principal.
10. Uma oportunidade perdida representa a tentativa de comercialização de um único produto.
11. A quantidade solicitada e a quantidade disponível no momento da ocorrência são registradas para permitir análises de disponibilidade.
12. A quantidade recuperada representa a parcela da oportunidade que posteriormente se converteu em venda.

## 5. Decisões de modelagem

Durante a construção do modelo, foram estabelecidas algumas decisões importantes:

- **Separação de vendas e itens de venda:** permite representar vendas compostas por vários produtos sem duplicar informações da operação comercial.
- **Separação de produtos e categorias:** evita a repetição de informações de classificação nos registros dos produtos.
- **Histórico de estoque:** permite analisar a disponibilidade dos produtos ao longo do tempo em diferentes unidades.
- **Padronização dos motivos de perda:** permite agrupar e comparar ocorrências de acordo com suas causas.
- **Uma oportunidade por produto:** facilita a mensuração das oportunidades perdidas e a identificação dos produtos com maior recorrência de ocorrências.

## 6. Considerações finais

A modelagem conceitual estabelece a estrutura inicial do banco de dados do RADAR, identificando as entidades envolvidas no processo comercial e suas respectivas relações.

Essa estrutura servirá como base para a próxima fase do projeto: a elaboração do modelo lógico, no qual serão definidos os atributos, as chaves primárias, as chaves estrangeiras e as demais restrições necessárias para a implementação do banco de dados relacional no PostgreSQL.