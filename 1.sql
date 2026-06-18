CREATE DATABASE BibliotecaEscola;
USE BibliotecaEscola;

CREATE TABLE Aluno (
    matricula VARCHAR(20) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Livro (
    isbn VARCHAR(20) PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    autor VARCHAR(100) NOT NULL
);

CREATE TABLE Emprestimo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    matrica_aluno VARCHAR(20) NOT NULL,
    isbn_livro VARCHAR(20) NOT NULL,
    data_emprestimo DATE NOT NULL,
    data_devolucao DATE,

    FOREIGN KEY (id_aluno) REFERENCES Aluno(matricula),
    FOREIGN KEY (id_livro) REFERENCES Livro(isbn)
);