
USE projeto_varejista;

-- TABELA 1: FORNECEDOR
CREATE TABLE fornecedor (
    id_fornecedor VARCHAR(10) NOT NULL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    endereco VARCHAR(150) NOT NULL
);

-- TABELA 2: MARCA
CREATE TABLE marca (
    id_marca VARCHAR(10) NOT NULL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    id_fornecedor VARCHAR(10) NOT NULL,
    FOREIGN KEY (id_fornecedor)
        REFERENCES fornecedor (id_fornecedor)
);

-- TABELA 3: PRODUTO
CREATE TABLE produto (
    id_produto VARCHAR(10) NOT NULL PRIMARY KEY,
    codigo VARCHAR(20) NOT NULL UNIQUE,
    lote VARCHAR(20) NOT NULL,
    nome VARCHAR(100) NOT NULL,
    tamanho VARCHAR(30),
    embalagem VARCHAR(30)
);

-- TABELA 4: PRODUTO_MARCA
CREATE TABLE produto_marca (
    id_produto VARCHAR(10) NOT NULL,
    id_marca VARCHAR(10) NOT NULL,
    PRIMARY KEY (id_produto, id_marca),
    FOREIGN KEY (id_produto)
        REFERENCES produto (id_produto),
    FOREIGN KEY (id_marca)
        REFERENCES marca (id_marca)
);

-- TABELA 5: LOJA
CREATE TABLE loja (
    id_loja VARCHAR(10) NOT NULL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    endereco VARCHAR(150),
    cidade VARCHAR(80),
    horario_atendimento VARCHAR(30) NOT NULL,
    tipo_loja VARCHAR(10) NOT NULL DEFAULT 'fisica'
);

-- TABELA 6: ESTOQUE
CREATE TABLE estoque (
    id_loja VARCHAR(10) NOT NULL,
    id_produto VARCHAR(10) NOT NULL,
    quantidade INT NOT NULL DEFAULT 0,
    preco DECIMAL(10,2) NOT NULL,
    estoque_minimo INT NOT NULL DEFAULT 0,
    PRIMARY KEY (id_loja, id_produto),
    FOREIGN KEY (id_loja)
        REFERENCES loja (id_loja),
    FOREIGN KEY (id_produto)
        REFERENCES produto (id_produto)
);

-- TABELA 7: CLIENTE
CREATE TABLE cliente (
    id_cliente VARCHAR(10) NOT NULL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) NOT NULL UNIQUE,
    celular VARCHAR(20) NOT NULL,
    endereco VARCHAR(150) NOT NULL,
    tipo_cliente VARCHAR(20) NOT NULL DEFAULT 'frequente',
    pontos INT NOT NULL DEFAULT 0
);

-- TABELA 8: DEPENDENTE
CREATE TABLE dependente (
    id_dependente INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_cliente VARCHAR(10) NOT NULL,
    nome VARCHAR(100) NOT NULL,
    parentesco VARCHAR(30) NOT NULL,
    FOREIGN KEY (id_cliente)
        REFERENCES cliente (id_cliente)
);

-- TABELA 9: PEDIDO
CREATE TABLE pedido (
    id_pedido VARCHAR(12) NOT NULL PRIMARY KEY,
    data DATE NOT NULL,
    tipo_pedido VARCHAR(10) NOT NULL,
    id_loja VARCHAR(10) NOT NULL,
    id_cliente VARCHAR(10),
    FOREIGN KEY (id_loja)
        REFERENCES loja (id_loja),
    FOREIGN KEY (id_cliente)
        REFERENCES cliente (id_cliente)
);

-- TABELA 10: ITEM_PEDIDO
CREATE TABLE item_pedido (
    id_pedido VARCHAR(12) NOT NULL,
    id_produto VARCHAR(10) NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_pedido, id_produto),
    FOREIGN KEY (id_pedido)
        REFERENCES pedido (id_pedido),
    FOREIGN KEY (id_produto)
        REFERENCES produto (id_produto)
);
