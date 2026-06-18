CREATE DATABASE ClinicaMedica;
USE ClinicaMedica;

CREATE TABLE Medico (
    crm VARCHAR(20) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    especialidade VARCHAR(100) NOT NULL
);

CREATE TABLE Paciente (
    cpf VARCHAR(20) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    data_nascimento DATE NOT NULL
);

CREATE TABLE Consulta (
    id INT AUTO_INCREMENT PRIMARY KEY,
    crm_medico VARCHAR(20) NOT NULL,
    cpf_paciente VARCHAR(20) NOT NULL,
    data_consulta DATE NOT NULL,
    horario TIME NOT NULL,
    valor DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (crm_medico) REFERENCES Medico(crm),
    FOREIGN KEY (cpf_paciente) REFERENCES Paciente(cpf)
);

CREATE TABLE Receita_Medica (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_consulta INT NOT NULL UNIQUE,
    orientacoes TEXT NOT NULL,

    FOREIGN KEY (id_consulta) REFERENCES Consulta(id)
);