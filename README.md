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
<a href="#BancoDeDados">🗄️ Banco de dados</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
<a href="#Resultados">🏆 Resultados</a>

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

<a id="BancoDeDados"></a>
## 🗄️ 7. Construção do banco de dados

Para analisar os dados, precisamos primeiro ter dados!

Como o objetivo é desenvolver um projeto completo de análise, decidi construir meu próprio banco de dados, em vez de depender exclusivamente de uma base pronta disponível na internet.

O banco será relacional e desenvolvido no PostgreSQL. Sua estrutura foi planejada para organizar as informações de maneira consistente, estabelecer relacionamentos entre os dados e permitir consultas analíticas posteriormente.

Antes de começar a criar as tabelas, precisamos definir como essas informações serão organizadas. Por isso, o desenvolvimento do banco começa pela modelagem de dados.

### 7.1. Modelagem conceitual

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



**VEJA MAIS EM:** `docs/modelo_conceitual.png` e `docs/modelagem_conceitual.md`.

### 7.2. Modelagem lógica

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



**VEJA MAIS EM:** `docs/modelo_logico.png` e `docs/modelagem_logica.md`.

### 7.3. Modelagem física

A próxima etapa será implementar o modelo no PostgreSQL.

Serão criadas as oito tabelas, seus relacionamentos, restrições e regras de integridade, considerando os recursos específicos do banco de dados.

Também serão tratadas nessa etapa algumas regras que não puderam ser representadas diretamente no modelo lógico devido às limitações da ferramenta de modelagem.

<a href="#Sumário">📖 Voltar ao Sumário</a>

<a id="Resultados"></a>
## 📈 8. Resultados esperados

Ao final do desenvolvimento, o RADAR deverá apresentar uma solução analítica composta por:

- Banco de dados relacional estruturado no PostgreSQL.
- Base de dados fictícia com informações de vendas, produtos, estoque e oportunidades perdidas.
- Consultas SQL para extração e análise de informações.
- Processo de tratamento e análise de dados utilizando Python e Pandas.
- Indicadores de desempenho comercial e oportunidades perdidas.
- Dashboard interativo desenvolvido no Power BI.

O objetivo é demonstrar, na prática, como dados operacionais podem ser organizados, tratados e transformados em informações úteis para a tomada de decisão.

<a href="#Sumário">📖 Voltar ao Sumário</a>
