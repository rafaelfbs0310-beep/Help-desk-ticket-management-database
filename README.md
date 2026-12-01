# Help Desk Ticket Management Database

Relational database for IT help desk ticket management, built with **MySQL**. It covers the full modeling cycle (conceptual → logical → physical), a normalized schema with foreign keys, sample data, and analytical SQL queries on ticket workload, resolution time and reopened tickets.

![MySQL](https://img.shields.io/badge/MySQL-8.x-4479A1?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-DDL%20%7C%20DML%20%7C%20DQL-blue)
![Status](https://img.shields.io/badge/status-completed-brightgreen)

## Overview

An IT support team needs to know who opened a ticket, for which piece of equipment, who handled it, how urgent it was, and how it ended. This project models that process in 8 related tables and answers operational questions such as:

- Which categories and departments generate the most tickets?
- What is each technician's workload and average resolution time?
- Which tickets were reopened, and which are high or critical priority?

## Data Model

The model was designed in three stages. The diagrams are in [`docs/diagrams`](docs/diagrams).

| Stage | Tool | File |
|---|---|---|
| Conceptual (ER), v1 | draw.io | [`conceptual-model-v1.png`](docs/diagrams/conceptual-model-v1.png) |
| Conceptual (ER), v2 — adds the *Equipment causes Ticket* relationship | draw.io | [`conceptual-model-v2.png`](docs/diagrams/conceptual-model-v2.png) |
| Logical | DBDesigner | [`logical-model.png`](docs/diagrams/logical-model.png) · [`logical-model.xml`](docs/diagrams/logical-model.xml) |
| Physical | MySQL | [`sql/01_schema.sql`](sql/01_schema.sql) |

![Logical model](docs/diagrams/logical-model.png)

### Tables

| Table | Description |
|---|---|
| `Setor` | Company departments |
| `Funcionario` | Employees (the clients who open tickets); each belongs to one department |
| `Equipamento` | Equipment assigned to an employee |
| `Tecnico` | Support technicians |
| `Categoria` | Ticket categories (hardware, software, network...) |
| `Prioridade` | Priority levels: `B` low, `M` medium, `A` high, `C` critical |
| `Chamado` | Tickets — the central table, with FKs to employee, equipment, technician, category and priority |
| `Historico` | Closing and reopening events; one ticket can have several entries |

See the [data dictionary](docs/data-dictionary.md) for columns and relationships.

### Relationships

- `Setor` 1 → N `Funcionario`
- `Funcionario` 1 → N `Equipamento`
- `Funcionario` 1 → N `Chamado`
- `Equipamento` 1 → N `Chamado`
- `Tecnico` 1 → N `Chamado`
- `Categoria` 1 → N `Chamado`
- `Prioridade` 1 → N `Chamado`
- `Chamado` 1 → N `Historico`

## Repository Structure

```
.
├── README.md
├── sql/
│   ├── 01_schema.sql        # DDL: database and tables
│   ├── 02_seed_data.sql     # DML: sample data (fictitious)
│   └── 03_queries.sql       # DQL: analysis queries
└── docs/
    ├── data-dictionary.md
    ├── portfolio-description.md
    └── diagrams/
        ├── conceptual-model-v1.png
        ├── conceptual-model-v2.png
        ├── logical-model.png
        └── logical-model.xml
```

## How to Run

Requirements: MySQL 8.x and a client (MySQL Workbench or the `mysql` CLI).

```bash
git clone https://github.com/rafaelfbs0310-beep/Help-desk-ticket-management-database.git
cd Help-desk-ticket-management-database

mysql -u <user> -p < sql/01_schema.sql
mysql -u <user> -p < sql/02_seed_data.sql
mysql -u <user> -p < sql/03_queries.sql
```

`01_schema.sql` drops and recreates the `Sistema_chamados` database, so do not run it against a database you want to keep.

## Example Queries

Average resolution time per technician:

```sql
SELECT t.nome AS tecnico,
       ROUND(AVG(DATEDIFF(h.Data_Fechamento, c.Data_abertura)), 2) AS media_dias
FROM Chamado c
INNER JOIN Historico h ON h.Chamado_ID_cham = c.ID_cham
INNER JOIN Tecnico t   ON t.ID_Tec = c.Tecnico_ID_Tec
WHERE h.Status_final = 'Resolvido'
GROUP BY t.ID_Tec, t.nome
ORDER BY media_dias;
```

Tickets per category:

```sql
SELECT c.tipo AS categoria, COUNT(*) AS total_chamados
FROM Chamado ch
INNER JOIN Categoria c ON c.ID_Cat = ch.Categoria_ID_Cat
GROUP BY c.ID_Cat, c.tipo
ORDER BY total_chamados DESC;
```

The full set of 17 queries (basic, aggregation, joins, service-level analysis) is in [`sql/03_queries.sql`](sql/03_queries.sql).

## Skills Demonstrated

- Conceptual, logical and physical data modeling (ER diagrams)
- Relational design: primary keys, foreign keys, 1:N relationships
- SQL: DDL, DML and DQL
- Multi-table `INNER JOIN` / `LEFT JOIN`, `GROUP BY`, aggregate functions, date arithmetic
- Technical documentation

## Known Limitations and Next Steps

- `Equipamento.Setor` stores the department name as text, duplicating information reachable through `Funcionario` → `Setor`. Replacing it with a foreign key would remove the redundancy.
- `Chamado.Status_inicial` and `Historico.Status_final` are free text; lookup tables or `ENUM` would enforce valid values.
- `Tecnico.especialidade` exists in the schema but is not populated in the sample data.
- Planned: indexes for frequent queries, views for common reports, and a Python script to consume the data.

## Author

**Rafael Ferreira Barbosa Santos** — Software Engineering student, focused on IT, data and AI.
GitHub: [@rafaelfbs0310-beep](https://github.com/rafaelfbs0310-beep)
