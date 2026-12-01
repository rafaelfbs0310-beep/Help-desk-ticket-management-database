-- ============================================================
-- Help Desk Ticket Management Database
-- File: 02_seed_data.sql
-- Purpose: DML (Data Manipulation Language) - sample data
-- Run after 01_schema.sql. All data is fictitious.
-- ============================================================

USE Sistema_chamados;

INSERT INTO Setor (ID_set, nome_set) VALUES
(1, 'Tecnologia da Informação'),
(2, 'Recursos Humanos'),
(3, 'Financeiro'),
(4, 'Produção'),
(5, 'Logística'),
(6, 'Administrativo');

INSERT INTO Funcionario (ID_Func, Setor_ID_Set, Nome_Func, Cargo, Data_Admissao) VALUES
(1,  1, 'Carlos Eduardo Silva',    'Analista de Sistemas',      '2022-03-15'),
(2,  2, 'Mariana Oliveira Santos', 'Analista de RH',            '2021-07-12'),
(3,  3, 'Rafael Mendes Costa',     'Analista Financeiro',       '2023-01-20'),
(4,  4, 'Joao Pedro Almeida',      'Operador de Producao',      '2024-05-10'),
(5,  5, 'Fernanda Souza Lima',     'Assistente de Logistica',   '2022-11-08'),
(6,  6, 'Lucas Gabriel Ferreira',  'Assistente Administrativo', '2024-02-19'),
(7,  4, 'Andre Luiz Martins',      'Supervisor de Producao',    '2020-08-03'),
(8,  2, 'Camila Rodrigues Alves',  'Assistente de RH',          '2025-01-13'),
(9,  3, 'Bruno Henrique Rocha',    'Auxiliar Financeiro',       '2025-04-07'),
(10, 1, 'Juliana Cristina Souza',  'Desenvolvedora',            '2023-09-25');

INSERT INTO Tecnico (ID_Tec, nome) VALUES
(1, 'Diego Martins'),
(2, 'Thiago Rodrigues'),
(3, 'Gustavo Almeida'),
(4, 'Patricia Fernandes');

INSERT INTO Categoria (ID_Cat, tipo) VALUES
(1, 'Hardware'),
(2, 'Software'),
(3, 'Rede'),
(4, 'Acesso'),
(5, 'Impressora'),
(6, 'E-mail'),
(7, 'Seguranca da Informacao');

INSERT INTO Prioridade (ID_Priorid, Grau, Descricao) VALUES
(1, 'B', 'Problema sem impacto significativo nas atividades'),
(2, 'M', 'Problema que prejudica parcialmente as atividades'),
(3, 'A', 'Problema que compromete uma atividade importante'),
(4, 'C', 'Problema que interrompe uma operacao essencial');

INSERT INTO Equipamento (ID_equip, Funcionario_ID_Func, Cat_equip, Setor, Funcao) VALUES
(1,  1,  'Notebook',            'Tecnologia da Informacao', 'Desenvolvimento de sistemas'),
(2,  2,  'Desktop',             'Recursos Humanos',         'Rotinas de RH'),
(3,  3,  'Desktop',             'Financeiro',               'Controle financeiro'),
(4,  4,  'Terminal Industrial', 'Producao',                 'Controle da producao'),
(5,  5,  'Notebook',            'Logistica',                'Controle de estoque'),
(6,  6,  'Desktop',             'Administrativo',           'Rotinas administrativas'),
(7,  7,  'Desktop',             'Producao',                 'Supervisao da producao'),
(8,  8,  'Notebook',            'Recursos Humanos',         'Gestao de documentos'),
(9,  9,  'Desktop',             'Financeiro',               'Lancamentos financeiros'),
(10, 10, 'Notebook',            'Tecnologia da Informacao', 'Desenvolvimento de sistemas');

INSERT INTO Chamado
(ID_cham, Categoria_ID_Cat, Prioridade_ID_Priorid, Equipamento_ID_equip,
 Tecnico_ID_Tec, Funcionario_ID_Func, Status_inicial, Data_abertura) VALUES
(1,  3, 3, 1,  1, 1,  'Aberto', '2026-09-01'),
(2,  2, 2, 2,  2, 2,  'Aberto', '2026-09-02'),
(3,  1, 3, 3,  1, 3,  'Aberto', '2026-09-03'),
(4,  3, 4, 4,  3, 4,  'Aberto', '2026-09-03'),
(5,  5, 2, 5,  4, 5,  'Aberto', '2026-09-04'),
(6,  4, 2, 6,  2, 6,  'Aberto', '2026-09-05'),
(7,  1, 3, 7,  3, 7,  'Aberto', '2026-09-06'),
(8,  6, 2, 8,  4, 8,  'Aberto', '2026-09-08'),
(9,  2, 1, 9,  2, 9,  'Aberto', '2026-09-09'),
(10, 7, 4, 10, 1, 10, 'Aberto', '2026-09-10'),
(11, 3, 2, 5,  4, 5,  'Aberto', '2026-09-11'),
(12, 1, 1, 6,  3, 6,  'Aberto', '2026-09-12'),
(13, 4, 3, 2,  2, 2,  'Aberto', '2026-09-15'),
(14, 2, 2, 1,  1, 1,  'Aberto', '2026-09-17'),
(15, 5, 3, 9,  4, 9,  'Aberto', '2026-09-18');

INSERT INTO Historico (ID_Hist, Chamado_ID_cham, Data_Fechamento, Status_final) VALUES
(1,  1,  '2026-09-01', 'Resolvido'),
(2,  2,  '2026-09-02', 'Resolvido'),
(3,  3,  '2026-09-03', 'Resolvido'),
(4,  4,  '2026-09-03', 'Resolvido'),
(5,  5,  '2026-09-04', 'Resolvido'),
(6,  6,  '2026-09-05', 'Resolvido'),
(7,  7,  '2026-09-07', 'Resolvido'),
(8,  8,  '2026-09-08', 'Resolvido'),
(9,  9,  '2026-09-09', 'Resolvido'),
(10, 10, '2026-09-11', 'Resolvido'),
(11, 11, '2026-09-12', 'Resolvido'),
(12, 12, '2026-09-12', 'Resolvido'),
(13, 13, '2026-09-16', 'Resolvido'),
(14, 14, '2026-09-18', 'Resolvido'),
(15, 15, '2026-09-19', 'Resolvido'),
(16, 5,  '2026-09-05', 'Reaberto');
