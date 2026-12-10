-- Criar Tabelas:

CREATE TABLE lojas(
	id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	nome VARCHAR(150) NOT NULL UNIQUE,
	cidade VARCHAR(100) NOT NULL,
	estado CHAR(2) NOT NULL
);

CREATE TABLE categorias(
	id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	nome VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE produtos(
	sku INT PRIMARY KEY,
	nome VARCHAR(150) NOT NULL UNIQUE,
	id_categoria INT,
	preco NUMERIC(12,2) NOT NULL CHECK (preco > 0),
	custo NUMERIC(12,2) NOT NULL CHECK (custo >= 0),
FOREIGN KEY (id_categoria) REFERENCES categorias(id)
);

CREATE TABLE vendas(
	id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	nsu VARCHAR(30) NOT NULL UNIQUE,
	data_hora TIMESTAMP NOT NULL,
	id_loja INT NOT NULL,
	canal VARCHAR(50) NOT NULL,
FOREIGN KEY (id_loja) REFERENCES lojas(id)
);

CREATE TABLE itens_venda(
	id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	id_venda INT NOT NULL,
	sku_produto INT NOT NULL,
	qtd INT NOT NULL CHECK (qtd > 0),
	preco NUMERIC(12,2) NOT NULL CHECK (preco > 0),
FOREIGN KEY (id_venda) REFERENCES vendas(id),
FOREIGN KEY (sku_produto) REFERENCES produtos(sku)
);

CREATE TABLE historico_estoque(
	id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	id_loja INT NOT NULL,
	sku_produto INT NOT NULL,
	data DATE NOT NULL,
	qtd_estoque INT NOT NULL CHECK (qtd_estoque >= 0),
FOREIGN KEY (id_loja) REFERENCES lojas(id),
FOREIGN KEY (sku_produto) REFERENCES produtos(sku),
UNIQUE (id_loja, sku_produto, data)
);

CREATE TABLE motivos_perda(
	id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	nome VARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE oportunidades_perdidas(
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