-- ============================================================
-- Help Desk Ticket Management Database
-- File: 03_queries.sql
-- Purpose: DQL (Data Query Language) - analysis queries
-- Run after 01_schema.sql and 02_seed_data.sql.
-- ============================================================

USE Sistema_chamados;

-- ------------------------------------------------------------
-- 1. Basic queries
-- ------------------------------------------------------------

-- 1.1 List all departments
SELECT * FROM Setor;

-- 1.2 Employees of the IT department (Setor 1)
SELECT * FROM Funcionario
WHERE Setor_ID_Set = 1;

-- 1.3 Employees ordered by department
SELECT * FROM Funcionario
ORDER BY Setor_ID_Set;

-- 1.4 Total number of employees
SELECT COUNT(*) AS total_funcionarios FROM Funcionario;

-- ------------------------------------------------------------
-- 2. Aggregation
-- ------------------------------------------------------------

-- 2.1 Employees per department (ID only)
SELECT Setor_ID_Set, COUNT(*) AS total_funcionarios
FROM Funcionario
GROUP BY Setor_ID_Set;

-- 2.2 Employees per department (with department name)
SELECT s.nome_set, COUNT(f.ID_Func) AS total_funcionarios
FROM Setor s
LEFT JOIN Funcionario f ON f.Setor_ID_Set = s.ID_set
GROUP BY s.ID_set, s.nome_set
ORDER BY total_funcionarios DESC;

-- 2.3 Tickets per category
SELECT c.tipo AS categoria, COUNT(*) AS total_chamados
FROM Chamado ch
INNER JOIN Categoria c ON c.ID_Cat = ch.Categoria_ID_Cat
GROUP BY c.ID_Cat, c.tipo
ORDER BY total_chamados DESC;

-- 2.4 Tickets per technician (workload)
SELECT t.nome AS tecnico, COUNT(*) AS total_chamados
FROM Chamado ch
INNER JOIN Tecnico t ON t.ID_Tec = ch.Tecnico_ID_Tec
GROUP BY t.ID_Tec, t.nome
ORDER BY total_chamados DESC;

-- 2.5 Tickets per priority level
SELECT p.Grau, p.Descricao, COUNT(*) AS total_chamados
FROM Chamado ch
INNER JOIN Prioridade p ON p.ID_Priorid = ch.Prioridade_ID_Priorid
GROUP BY p.ID_Priorid, p.Grau, p.Descricao
ORDER BY p.ID_Priorid;

-- ------------------------------------------------------------
-- 3. Joins
-- ------------------------------------------------------------

-- 3.1 Employees with their department
SELECT f.ID_Func, f.Nome_Func, f.Cargo, s.nome_set AS setor
FROM Funcionario f
INNER JOIN Setor s ON f.Setor_ID_Set = s.ID_set;

-- 3.2 Ticket history joined with its ticket
SELECT *
FROM Historico h
INNER JOIN Chamado c ON h.Chamado_ID_cham = c.ID_cham;

-- 3.3 Resolved tickets with closing date
SELECT c.ID_cham, h.Data_Fechamento, h.Status_final
FROM Chamado c
INNER JOIN Historico h ON c.ID_cham = h.Chamado_ID_cham
WHERE h.Status_final = 'Resolvido';

-- 3.4 Complete ticket report (employee, department, equipment,
--     category, priority, technician and opening date)
SELECT c.ID_cham,
       f.Nome_Func   AS solicitante,
       s.nome_set    AS setor,
       e.Cat_equip   AS equipamento,
       cat.tipo      AS categoria,
       p.Grau        AS prioridade,
       t.nome        AS tecnico,
       c.Data_abertura
FROM Chamado c
INNER JOIN Funcionario f ON f.ID_Func   = c.Funcionario_ID_Func
INNER JOIN Setor s       ON s.ID_set    = f.Setor_ID_Set
INNER JOIN Equipamento e ON e.ID_equip  = c.Equipamento_ID_equip
INNER JOIN Categoria cat ON cat.ID_Cat  = c.Categoria_ID_Cat
INNER JOIN Prioridade p  ON p.ID_Priorid = c.Prioridade_ID_Priorid
INNER JOIN Tecnico t     ON t.ID_Tec    = c.Tecnico_ID_Tec
ORDER BY c.ID_cham;

-- ------------------------------------------------------------
-- 4. Service-level analysis
-- ------------------------------------------------------------

-- 4.1 Resolution time in days per resolved ticket
SELECT c.ID_cham,
       c.Data_abertura,
       h.Data_Fechamento,
       DATEDIFF(h.Data_Fechamento, c.Data_abertura) AS dias_para_resolver
FROM Chamado c
INNER JOIN Historico h ON h.Chamado_ID_cham = c.ID_cham
WHERE h.Status_final = 'Resolvido'
ORDER BY dias_para_resolver DESC;

-- 4.2 Average resolution time per technician
SELECT t.nome AS tecnico,
       ROUND(AVG(DATEDIFF(h.Data_Fechamento, c.Data_abertura)), 2) AS media_dias
FROM Chamado c
INNER JOIN Historico h ON h.Chamado_ID_cham = c.ID_cham
INNER JOIN Tecnico t   ON t.ID_Tec = c.Tecnico_ID_Tec
WHERE h.Status_final = 'Resolvido'
GROUP BY t.ID_Tec, t.nome
ORDER BY media_dias;

-- 4.3 Tickets that were reopened
SELECT c.ID_cham, f.Nome_Func AS solicitante, h.Data_Fechamento AS data_reabertura
FROM Historico h
INNER JOIN Chamado c     ON c.ID_cham = h.Chamado_ID_cham
INNER JOIN Funcionario f ON f.ID_Func = c.Funcionario_ID_Func
WHERE h.Status_final = 'Reaberto';

-- 4.4 Critical and high priority tickets (Grau C or A)
SELECT c.ID_cham, p.Grau, cat.tipo AS categoria, c.Data_abertura
FROM Chamado c
INNER JOIN Prioridade p  ON p.ID_Priorid = c.Prioridade_ID_Priorid
INNER JOIN Categoria cat ON cat.ID_Cat   = c.Categoria_ID_Cat
WHERE p.Grau IN ('C', 'A')
ORDER BY p.Grau DESC, c.Data_abertura;
