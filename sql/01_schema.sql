-- ============================================================
-- Help Desk Ticket Management Database
-- File: 01_schema.sql
-- Purpose: DDL (Data Definition Language) - database structure
-- Engine: MySQL 8.x
-- ============================================================

DROP DATABASE IF EXISTS Sistema_chamados;
CREATE DATABASE Sistema_chamados;
USE Sistema_chamados;

-- ------------------------------------------------------------
-- Independent (lookup) tables - created first because other
-- tables reference them through foreign keys.
-- ------------------------------------------------------------

-- Company departments (e.g. IT, HR, Finance)
CREATE TABLE Setor (
    ID_set   INT AUTO_INCREMENT PRIMARY KEY,
    nome_set VARCHAR(100)
);

-- Ticket categories (e.g. Hardware, Software, Network)
CREATE TABLE Categoria (
    ID_Cat INT AUTO_INCREMENT PRIMARY KEY,
    tipo   VARCHAR(100)
);

-- Ticket priority levels (B = low, M = medium, A = high, C = critical)
CREATE TABLE Prioridade (
    ID_Priorid INT AUTO_INCREMENT PRIMARY KEY,
    Descricao  VARCHAR(100),
    Grau       CHAR(2)
);

-- IT support technicians
CREATE TABLE Tecnico (
    ID_Tec        INT AUTO_INCREMENT PRIMARY KEY,
    nome          VARCHAR(100),
    especialidade VARCHAR(100)
);

-- ------------------------------------------------------------
-- Dependent tables
-- ------------------------------------------------------------

-- Employees (the "clients" who open tickets); each belongs to a department
CREATE TABLE Funcionario (
    ID_Func       INT AUTO_INCREMENT PRIMARY KEY,
    Nome_Func     VARCHAR(100),
    Cargo         VARCHAR(100),
    Data_Admissao DATE,
    Setor_ID_Set  INT,
    FOREIGN KEY (Setor_ID_Set) REFERENCES Setor (ID_set)
);

-- Equipment assigned to an employee
CREATE TABLE Equipamento (
    ID_equip            INT AUTO_INCREMENT PRIMARY KEY,
    Cat_equip           VARCHAR(100),
    Setor               VARCHAR(100),
    Funcao              VARCHAR(100),
    Funcionario_ID_Func INT,
    FOREIGN KEY (Funcionario_ID_Func) REFERENCES Funcionario (ID_Func)
);

-- Support tickets: the central table, linking employee, equipment,
-- technician, category and priority
CREATE TABLE Chamado (
    ID_cham               INT AUTO_INCREMENT PRIMARY KEY,
    Status_inicial        VARCHAR(100),
    Data_abertura         DATE,
    Categoria_ID_Cat      INT,
    Prioridade_ID_Priorid INT,
    Equipamento_ID_equip  INT,
    Tecnico_ID_Tec        INT,
    Funcionario_ID_Func   INT,
    FOREIGN KEY (Categoria_ID_Cat)      REFERENCES Categoria (ID_Cat),
    FOREIGN KEY (Prioridade_ID_Priorid) REFERENCES Prioridade (ID_Priorid),
    FOREIGN KEY (Equipamento_ID_equip)  REFERENCES Equipamento (ID_equip),
    FOREIGN KEY (Tecnico_ID_Tec)        REFERENCES Tecnico (ID_Tec),
    FOREIGN KEY (Funcionario_ID_Func)   REFERENCES Funcionario (ID_Func)
);

-- Ticket history: closing/reopening events (one ticket can have several)
CREATE TABLE Historico (
    ID_Hist          INT AUTO_INCREMENT PRIMARY KEY,
    Data_Fechamento  DATE,
    Status_final     VARCHAR(100),
    Chamado_ID_cham  INT,
    FOREIGN KEY (Chamado_ID_cham) REFERENCES Chamado (ID_cham)
);
