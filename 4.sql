CREATE DATABASE Ecommerce;
USE Ecommerce;

CREATE TABLE Cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cep VARCHAR(20) NOT NULL
);

CREATE TABLE Produto (
    codigo INT AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(200) NOT NULL,
    preco DECIMAL(10,2) NOT NULL
);

CREATE TABLE Pedido (
    numero INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    data_pedido DATE NOT NULL,

    FOREIGN KEY (id_cliente) REFERENCES Cliente(id)
);

CREATE TABLE Item_Pedido (
    id INT AUTO_INCREMENT PRIMARY KEY,
    numero_pedido INT NOT NULL,
    codigo_produto INT NOT NULL,
    quantidade INT NOT NULL,
    preco_venda DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (numero_pedido) REFERENCES Pedido(numero),
    FOREIGN KEY (codigo_produto) REFERENCES Produto(codigo)
);