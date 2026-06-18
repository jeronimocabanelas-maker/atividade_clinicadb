
CREATE DATABASE ClinicaDB;


USE ClinicaDB;


CREATE TABLE Especialidades(
    id INT PRIMARY KEY IDENTITY (1,1),
    nome VARCHAR (100) NOT NULL,
    sala VARCHAR (10) NOT NULL
);


CREATE TABLE Medicos(
    id INT PRIMARY KEY IDENTITY (1,1),
    nome VARCHAR (100) NOT NULL,
    crm VARCHAR (20) UNIQUE NOT NULL,
    especialidade_id INT,
    
    FOREIGN KEY (especialidade_id) REFERENCES Especialidades(id)
);


INSERT INTO Especialidades (nome, sala) VALUES ('Cardiologia', 'Sala 67');
INSERT INTO Especialidades (nome, sala) VALUES ('Pediatria', 'Sala 499');

INSERT INTO Medicos (nome, crm, especialidade_id) VALUES ('Dr. Arnaldo Silva', 'CRM/SP 123456', 1);
INSERT INTO Medicos (nome, crm, especialidade_id) VALUES ('Dra. Juliana Costa', 'CRM/SP 789012', 1);
INSERT INTO Medicos (nome, crm, especialidade_id) VALUES ('Dr. Roberto Santos', 'CRM/RJ 456789', 2);


SELECT 
    Medicos.nome AS 'Nome do Médico',
    Medicos.crm AS 'CRM',
    * FROM Medicos;

SELECT 
    Especialidades.nome AS 'Nome da Especialidade',
    Especialidades.sala AS 'Sala de Atendimento',
    * FROM Especialidades;