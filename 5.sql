CREATE DATABASE CompanhiaAerea;
USE CompanhiaAerea;

CREATE TABLE Aeronave (
    prefixo VARCHAR(20) PRIMARY KEY,
    modelo VARCHAR(100) NOT NULL
);

CREATE TABLE Voo (
    numero INT PRIMARY KEY,
    origem VARCHAR(100) NOT NULL,
    destino VARCHAR(100) NOT NULL,
    horario DATETIME NOT NULL,
    prefixo_aeronave VARCHAR(20) NOT NULL,

    FOREIGN KEY (prefixo_aeronave) REFERENCES Aeronave(prefixo)
);

CREATE TABLE Tripulacao (
    codigo_funcional INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(100) NOT NULL
);

CREATE TABLE Check_In (
    id INT AUTO_INCREMENT PRIMARY KEY,
    numero_voo INT NOT NULL,
    codigo_tripulante INT NOT NULL,
    horario_apresentacao DATETIME NOT NULL,
    status_prontidao VARCHAR(50) NOT NULL,

    FOREIGN KEY (numero_voo) REFERENCES Voo(numero),

    FOREIGN KEY (codigo_tripulante) REFERENCES Tripulacao(codigo_funcional)
);