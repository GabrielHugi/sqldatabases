CREATE DATABASE Cafeteria;
USE Cafeteria;

CREATE TABLE Fornecedor (
    cnpj VARCHAR(20) PRIMARY KEY,
    razao_social VARCHAR(150) NOT NULL,
    telefone VARCHAR(20) NOT NULL
);

CREATE TABLE Produto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    quantidade_estoque INT NOT NULL,
    cnpj_fornecedor VARCHAR(20) NOT NULL,

    FOREIGN KEY (cnpj_fornecedor) REFERENCES Fornecedor(cnpj)
);