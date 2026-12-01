# Data Dictionary

Database: `Sistema_chamados` (MySQL 8.x). PK = primary key, FK = foreign key.

## Setor
| Column | Type | Key | Description |
|---|---|---|---|
| ID_set | INT AUTO_INCREMENT | PK | Department ID |
| nome_set | VARCHAR(100) | | Department name |

## Funcionario
| Column | Type | Key | Description |
|---|---|---|---|
| ID_Func | INT AUTO_INCREMENT | PK | Employee ID |
| Nome_Func | VARCHAR(100) | | Full name |
| Cargo | VARCHAR(100) | | Job title |
| Data_Admissao | DATE | | Hire date |
| Setor_ID_Set | INT | FK → Setor.ID_set | Department |

## Equipamento
| Column | Type | Key | Description |
|---|---|---|---|
| ID_equip | INT AUTO_INCREMENT | PK | Equipment ID |
| Cat_equip | VARCHAR(100) | | Equipment type (Notebook, Desktop...) |
| Setor | VARCHAR(100) | | Department name (text) |
| Funcao | VARCHAR(100) | | Purpose of the equipment |
| Funcionario_ID_Func | INT | FK → Funcionario.ID_Func | Assigned employee |

## Tecnico
| Column | Type | Key | Description |
|---|---|---|---|
| ID_Tec | INT AUTO_INCREMENT | PK | Technician ID |
| nome | VARCHAR(100) | | Name |
| especialidade | VARCHAR(100) | | Specialty |

## Categoria
| Column | Type | Key | Description |
|---|---|---|---|
| ID_Cat | INT AUTO_INCREMENT | PK | Category ID |
| tipo | VARCHAR(100) | | Category name |

## Prioridade
| Column | Type | Key | Description |
|---|---|---|---|
| ID_Priorid | INT AUTO_INCREMENT | PK | Priority ID |
| Descricao | VARCHAR(100) | | Impact description |
| Grau | CHAR(2) | | `B` low, `M` medium, `A` high, `C` critical |

## Chamado
| Column | Type | Key | Description |
|---|---|---|---|
| ID_cham | INT AUTO_INCREMENT | PK | Ticket ID |
| Status_inicial | VARCHAR(100) | | Status when opened |
| Data_abertura | DATE | | Opening date |
| Categoria_ID_Cat | INT | FK → Categoria.ID_Cat | Category |
| Prioridade_ID_Priorid | INT | FK → Prioridade.ID_Priorid | Priority |
| Equipamento_ID_equip | INT | FK → Equipamento.ID_equip | Equipment involved |
| Tecnico_ID_Tec | INT | FK → Tecnico.ID_Tec | Assigned technician |
| Funcionario_ID_Func | INT | FK → Funcionario.ID_Func | Requesting employee |

## Historico
| Column | Type | Key | Description |
|---|---|---|---|
| ID_Hist | INT AUTO_INCREMENT | PK | History entry ID |
| Data_Fechamento | DATE | | Date of the closing/reopening event |
| Status_final | VARCHAR(100) | | `Resolvido` or `Reaberto` |
| Chamado_ID_cham | INT | FK → Chamado.ID_cham | Related ticket |

## Naming note
Table and column names are in Portuguese, matching the original modeling diagrams. Documentation and comments are in English.
