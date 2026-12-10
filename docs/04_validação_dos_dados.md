# 04. Documentação da Validação da integridade e consistência dos dados

**Projeto:** RADAR — Inteligência de Vendas e Oportunidades Perdidas

**Autor:** Juan Vitor Amorim

**Etapa:** Geração e população de dados

**SGBD:** PostgreSQL

**(Uso de inteligência artificial)**

## 1. Objetivo

Após a criação e a população do banco de dados, foi necessário verificar se os registros estavam estruturados corretamente e se as informações respeitavam os relacionamentos e as regras definidos durante a modelagem.

Essa etapa teve como objetivo identificar:

- Registros sem correspondência em tabelas relacionadas.
- Duplicidades nos dados.
- Valores numéricos inválidos.
- Problemas de relacionamento entre vendas e itens.
- Falhas na cobertura do histórico de estoque.
- Inconsistências entre os motivos de perda e os dados registrados.

As verificações foram realizadas por meio de consultas SQL no PostgreSQL.

Todas as consultas utilizadas estão disponíveis em [`sql/09_validacao_dados.sql`](../sql/09_validacao_dados.sql).

## 2. Integridade referencial

A integridade referencial garante que os relacionamentos entre as tabelas apontem para registros existentes.

Foram verificadas oito relações:

| Relacionamento | Verificação |
|---|---|
| `vendas` → `lojas` | Toda venda possui uma loja cadastrada. |
| `itens_venda` → `vendas` | Todo item pertence a uma venda existente. |
| `itens_venda` → `produtos` | Todo item referencia um produto cadastrado. |
| `historico_estoque` → `lojas` | Todo registro de estoque pertence a uma loja existente. |
| `historico_estoque` → `produtos` | Todo registro de estoque referencia um produto existente. |
| `oportunidades_perdidas` → `lojas` | Toda oportunidade pertence a uma loja existente. |
| `oportunidades_perdidas` → `motivos_perda` | Toda oportunidade possui um motivo cadastrado. |
| `oportunidades_perdidas` → `produtos` | Quando o produto é informado, ele deve existir no cadastro. |

**Resultado:** as oito verificações retornaram zero registros órfãos.

## 3. Identificação de duplicidades

Foram realizadas consultas para identificar registros repetidos em critérios importantes para o funcionamento do banco.

Os critérios analisados foram:

- NSU duplicado na tabela `vendas`.
- Repetição da combinação de loja, produto e data em `historico_estoque`.
- Repetição de oportunidades considerando seus principais campos de identificação.

**Resultado:** nenhuma duplicidade foi encontrada nos critérios analisados.

## 4. Validação de valores numéricos

Foram verificadas condições incompatíveis com as regras básicas estabelecidas para os dados.

| Tabela | Critério |
|---|---|
| `produtos` | Preço maior que zero. |
| `produtos` | Custo maior ou igual a zero. |
| `itens_venda` | Quantidade maior que zero. |
| `itens_venda` | Preço maior que zero. |
| `historico_estoque` | Quantidade em estoque maior ou igual a zero. |
| `oportunidades_perdidas` | Quantidade pendente, quando informada, maior que zero. |
| `oportunidades_perdidas` | Estoque disponível, quando informado, maior ou igual a zero. |
| `oportunidades_perdidas` | Valor estimado, quando informado, maior ou igual a zero. |

**Resultado:** não foram encontradas violações dos critérios numéricos analisados.

É importante observar que os campos opcionais foram avaliados respeitando sua possibilidade de receber `NULL`. A ausência de um valor não representa, isoladamente, uma violação de uma regra numérica.

## 5. Consistência entre vendas e itens de venda

Uma venda deve possuir pelo menos um item associado para representar uma transação comercial completa.

Foram realizadas duas verificações:

1. Vendas sem itens associados.
2. Itens de venda sem uma venda correspondente.

**Resultado:**

| Verificação | Registros |
|---|---:|
| Vendas sem itens | 0 |
| Itens sem venda | 0 |

Todas as vendas possuem itens associados e todos os itens estão vinculados a uma venda existente.

## 6. Cobertura do histórico de estoque

O histórico foi planejado para registrar diariamente cada produto em cada loja, durante todo o período da simulação.

A cobertura esperada era:

**20 lojas × 500 produtos × 365 dias = 3.650.000 registros.**

A consulta de conferência retornou:

| Indicador | Resultado |
|---|---:|
| Registros de estoque | 3.650.000 |
| Lojas | 20 |
| Produtos | 500 |
| Dias registrados | 365 |
| Primeira data | 01/01/2025 |
| Última data | 31/12/2025 |

O resultado confirma a quantidade esperada de registros e a abrangência das dimensões verificadas.

## 7. Consistência das oportunidades perdidas

Além das verificações estruturais, foram analisadas as regras de negócio relacionadas aos motivos das oportunidades perdidas.

Para os registros associados a produtos, foram consideradas as seguintes condições:

| Motivo | Condição esperada |
|---|---|
| Indisponibilidade | Produto identificado e estoque igual a zero. |
| Quantidade insuficiente | Produto identificado, quantidade pendente informada e estoque maior que zero. |
| Preço | Produto identificado e valor estimado compatível com o preço cadastrado utilizado na geração. |
| Atendimento | Registro operacional sem necessidade de associação a produto. |
| Fila | Registro operacional sem necessidade de associação a produto. |

Essa análise permitiu separar os registros coerentes daqueles que apresentam problemas intencionais de preenchimento ou de compatibilidade com o motivo informado.

## 8. Inconsistências intencionais

Durante a geração dos dados, foram adicionados 153 registros com inconsistências controladas à tabela `oportunidades_perdidas`.

O objetivo foi simular problemas que poderiam ocorrer no registro de informações operacionais e criar exemplos para as próximas etapas de identificação e tratamento de dados.

| Inconsistência | Quantidade |
|---|---:|
| Indisponibilidade com estoque positivo | 30 |
| Indisponibilidade com estoque não informado (`NULL`) | 30 |
| Quantidade insuficiente sem quantidade pendente (`NULL`) | 30 |
| Preço sem valor estimado (`NULL`) | 30 |
| Preço com valor estimado divergente | 15 |
| Quantidade insuficiente com estoque zerado | 18 |
| **Total** | **153** |

Esses registros foram inseridos propositalmente e não devem ser interpretados como falhas acidentais da geração.

A análise das regras de negócio identificou as seguintes quantidades de registros inconsistentes:

| Motivo | Inconsistências identificadas |
|---|---:|
| Indisponibilidade | 60 |
| Quantidade insuficiente | 48 |
| Preço | 45 |
| Atendimento | 0 |
| Fila | 0 |
| **Total** | **153** |

Os registros de atendimento e fila não exigem associação a produtos, estoque ou valores estimados. Por isso, a ausência desses campos não representa uma inconsistência nesses motivos.

## 9. Resultado geral

As verificações permitiram confirmar que:

- Os relacionamentos analisados não apresentam registros órfãos.
- Não foram identificadas duplicidades nos critérios definidos.
- Os valores numéricos respeitam as condições básicas avaliadas.
- Todas as vendas possuem itens associados.
- Todos os itens pertencem a vendas existentes.
- O histórico de estoque possui a quantidade esperada de registros e cobre as dimensões planejadas.
- As inconsistências de negócio inseridas intencionalmente foram identificadas conforme os critérios estabelecidos.

É importante diferenciar **integridade estrutural** de **consistência de negócio**. Um registro pode possuir chaves válidas e valores numericamente permitidos pelo banco, mas ainda assim apresentar informações incompatíveis com o motivo da oportunidade perdida.

As 153 inconsistências foram mantidas na base para serem utilizadas nas próximas etapas de tratamento e análise.

Com a validação inicial concluída, o RADAR está preparado para avançar para o desenvolvimento de consultas analíticas e processos de tratamento dos dados.