CREATE DATABASE gbpdv
DEFAULT CHARACTER SET utf8
DEFAULT COLLATE utf8_general_ci;

USE gbpdv;

CREATE TABLE fornecedores (
    idFornecedor INT AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    fone VARCHAR(20) NOT NULL,
    email VARCHAR(50),
    site VARCHAR(100),
    PRIMARY KEY (idFornecedor)
) DEFAULT CHARSET = utf8;

CREATE TABLE clientes (
    idCliente INT AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    fone VARCHAR(20),
    email VARCHAR(50),
    PRIMARY KEY (idCliente)
) DEFAULT CHARSET = utf8;

CREATE TABLE produtos (
    idProduto INT AUTO_INCREMENT,
    codigoBarras VARCHAR(20) UNIQUE,
    descricao VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    precoCusto DECIMAL(10, 2) NOT NULL,
    precoVenda DECIMAL(10, 2) NOT NULL,
    quantidade INT NOT NULL DEFAULT 0,
    estoqueMinimo INT NOT NULL DEFAULT 0,
    idFornecedor INT NOT NULL,
    PRIMARY KEY (idProduto),
    CONSTRAINT fk_produtos_fornecedores
        FOREIGN KEY (idFornecedor)
        REFERENCES fornecedores (idFornecedor)
) DEFAULT CHARSET = utf8;
