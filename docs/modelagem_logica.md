# RADAR - Documentação da Modelagem Lógica 

**Projeto:** RADAR — Inteligência de Vendas e Oportunidades Perdidas  

**Autor:** Juan Vitor Amorim  

**Etapa:** Modelagem lógica  

**Ferramenta:** de modelagem: brModelo

**Status:** Concluída, com pendências para a modelagem física.

## 1. Objetivo

A modelagem lógica tem como objetivo transformar a estrutura definida no modelo conceitual em uma representação mais detalhada do banco de dados.

Nesta etapa foram definidos os atributos das entidades, os tipos de dados, as chaves primárias (PK), as chaves estrangeiras (FK), a obrigatoriedade dos campos e as restrições de unicidade.

O modelo foi desenvolvido considerando a futura implementação no PostgreSQL.

## 2. Estrutura do banco de dados

O banco de dados foi organizado em oito tabelas:

| Tabela | Finalidade |
|---|---|
| `lojas` | Armazena os dados das lojas participantes da análise. |
| `categorias` | Organiza os produtos por categoria. |
| `produtos` | Armazena as informações dos produtos, incluindo SKU, categoria, preço e custo. |
| `vendas` | Registra as vendas realizadas, identificando loja, data e canal. |
| `itens_venda` | Registra os produtos e suas respectivas quantidades e preços em cada venda. |
| `historico_estoque` | Armazena o histórico diário de estoque por loja e produto. |
| `motivos_perda` | Mantém o cadastro dos motivos relacionados às oportunidades perdidas. |
| `oportunidades_perdidas` | Registra oportunidades de venda não concretizadas e informações relacionadas à possível recuperação. |

## 3. Chaves e relacionamentos

As chaves primárias identificam individualmente os registros de cada tabela. As chaves estrangeiras estabelecem as relações entre as entidades.

| Tabela de origem | FK | Tabela de destino |
|---|---|---|
| `produtos` | `id_categoria` | `categorias.id` |
| `vendas` | `id_loja` | `lojas.id` |
| `itens_venda` | `id_venda` | `vendas.id` |
| `itens_venda` | `sku_produto` | `produtos.sku` |
| `historico_estoque` | `id_loja` | `lojas.id` |
| `historico_estoque` | `sku_produto` | `produtos.sku` |
| `oportunidades_perdidas` | `id_loja` | `lojas.id` |
| `oportunidades_perdidas` | `id_motivo_perda` | `motivos_perda.id` |
| `oportunidades_perdidas` | `sku_produto` | `produtos.sku` |

A FK `sku_produto` em `oportunidades_perdidas` aceita valores nulos, permitindo registrar ocorrências que não estejam associadas a um produto específico.

## 4. Tipos de dados

Os tipos foram definidos considerando a natureza das informações armazenadas e as possibilidades oferecidas pelo brModelo.

Na implementação física, alguns tipos serão ajustados para atender às características do PostgreSQL.

| Informação | Tipo previsto no PostgreSQL |
|---|---|
| Identificadores numéricos | `INTEGER` |
| Nomes e descrições | `VARCHAR` |
| Sigla do estado | `CHAR(2)` |
| Datas | `DATE` |
| Data e horário | `TIMESTAMP` |
| Quantidades | `INTEGER` |
| Valores monetários | `NUMERIC(12,2)` |
| Indicadores lógicos | `BOOLEAN` |

Os campos monetários utilizarão `NUMERIC(12,2)` no PostgreSQL para evitar problemas de precisão associados a números de ponto flutuante.

O SKU foi definido como identificador numérico do produto, funcionando como chave primária da tabela `produtos`.

## 5. Nulabilidade

Foi realizada a revisão da obrigatoriedade dos atributos de todas as tabelas.

Os campos obrigatórios foram configurados como `NOT NULL`, enquanto os campos que podem não possuir informação aplicável foram configurados para aceitar `NULL`.

Em especial, a tabela `oportunidades_perdidas` permite ausência de produto identificado, quantidade solicitada, estoque disponível ou valor estimado, conforme a natureza da ocorrência.

O campo `qtd_recuperada` deverá receber o valor padrão `0` na implementação física, quando aplicável.

## 6. Restrições de unicidade

Foram definidas as seguintes regras de unicidade:

- `lojas.nome`: não permite nomes duplicados.
- `categorias.nome`: não permite nomes duplicados.
- `motivos_perda.nome`: não permite motivos duplicados.
- `vendas.nsu`: não permite códigos NSU duplicados.
- `historico_estoque`: a combinação de loja, produto e data deverá ser única.

A restrição composta do histórico de estoque será implementada no PostgreSQL.

## 7. Pendências para a modelagem física

Devido às limitações do brModelo, duas regras de cardinalidade não puderam ser ajustadas diretamente no modelo lógico.

### 7.1. Oportunidades perdidas e produtos

O modelo lógico não permite alterar a cardinalidade para representar integralmente a opcionalidade do produto.

Na implementação física, será permitido que uma oportunidade perdida não esteja associada a um produto específico.

A FK `sku_produto` já está configurada para aceitar `NULL`.

### 7.2. Vendas e itens de venda

Será implementada uma regra para garantir que cada venda possua pelo menos um item associado.

Essa regra deverá ser tratada na implementação física, pois o brModelo não permite alterar a cardinalidade no modelo lógico.

## 8. Próximas etapas

Após a conclusão da modelagem lógica, o projeto seguirá para:

1. Implementação do modelo físico no PostgreSQL.
2. Criação das tabelas, chaves, relacionamentos e restrições.
3. Inserção e geração de dados fictícios para as lojas, produtos, vendas, estoque e oportunidades perdidas.
4. Validação das formas normais, incluindo 1FN, 2FN e 3FN.
5. Consultas SQL para análise de vendas, estoque e oportunidades perdidas.
6. Tratamento e análise dos dados utilizando Python e Pandas.
7. Construção de dashboards e indicadores no Power BI.

## 9. Considerações finais

A modelagem lógica estabelece a estrutura necessária para a construção do banco de dados RADAR.

As decisões tomadas nesta etapa consideram a organização das informações, a integridade referencial e as necessidades analíticas do projeto.

A validação formal das formas normais e a implementação das regras pendentes serão realizadas durante a construção e finalização do banco de dados físico.
