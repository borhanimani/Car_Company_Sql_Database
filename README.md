# Car Manufacturing Company Database

A relational database design for a car manufacturing company, built with **Microsoft SQL Server** and **SQL Server Management Studio (SSMS)** as a university database course project.

> 🇮🇷 نسخه فارسی: [README.fa.md](README.fa.md)

## Overview

The company designs and produces cars of different models and types every day, using parts it orders and receives. Its staff range from production and assembly workers to engineers and industrial designers. This database lets the company keep track of its **employees**, **cars**, **parts and materials**, **warehouses** and **sales destinations**, so it can manage staff, production and design from the data it collects.

The topic, the analysis of the business domain, the schema and the queries were all chosen and designed by the author. This is a stand-alone database project: **no application is connected to it**.

## What the database covers

- **Employees** and their roles (production, quality control, parts warehouse, car warehouse, assembly, design, administration, management)
- **Cars** and their specifications: model name, car type (SUV, Crossover, Electric, Race, …), manufacture date, expiration date (10 years after manufacture) and price
- **Car components**: engine, gearbox, cooling system and suspension
- **Car warehouse**: when each car entered and left storage, and who registered it
- **Parts / materials** and their types, manufacture date, expiration date (5 years after manufacture) and optional size
- **Parts warehouse**: when each material entered and left storage, and who registered it
- **Sale locations**: country, city and store each car is sent to

Intentionally **not** stored: buyer information, the number of cars produced, the number of parts produced or consumed, and the number of partner companies, cities, countries or stores.

See [docs/requirements.md](docs/requirements.md) for the full requirements.

## Tech stack

| Item | Tool |
|------|------|
| Database engine | Microsoft SQL Server |
| Language | T-SQL |
| Client | SQL Server Management Studio (SSMS) |
| ER diagram | ER-Assistant (`.erd`) |

## ER diagram

![ER diagram](diagrams/er-diagram.png)

The editable source is [`diagrams/er-diagram.erd`](diagrams/er-diagram.erd). A text version of the model is in [docs/database-design.md](docs/database-design.md).

## Repository structure

```
car-company-database/
├── README.md                     # English overview (this file)
├── README.fa.md                  # Persian overview
├── sql/
│   ├── 01_schema_and_sample_data.sql   # Creates the database, tables and sample data
│   └── 02_queries.sql                  # Example queries and a stored procedure
├── diagrams/
│   ├── er-diagram.png                  # ER diagram image
│   └── er-diagram.erd                  # ER diagram source file
└── docs/
    ├── requirements.md                 # Project requirements (English)
    ├── requirements.fa.md              # Project requirements (Persian, original)
    ├── database-design.md              # Entities, relationships, design decisions
    ├── data-dictionary.md              # Every table and column
    ├── queries.md                      # What each query does
    ├── setup.md                        # How to run the project
    └── known-issues.md                 # Known limitations and improvement ideas
```

## Getting started

1. Open SSMS and connect to a SQL Server instance.
2. Run `sql/01_schema_and_sample_data.sql` to create the `My_Project` database, its tables and sample rows.
3. Run `sql/02_queries.sql` (or individual statements from it) to try the queries.

Detailed steps are in [docs/setup.md](docs/setup.md). Please also read [docs/known-issues.md](docs/known-issues.md) before running the scripts.

## Example queries

| # | Query | Concepts |
|---|-------|----------|
| 1 | Cars in storage with full specifications | Multi-table join (7 tables) |
| 2 | Sales with car, store and registering employee | Multi-table join (4 tables), string concatenation |
| 3 | Number of employees per role | `GROUP BY`, `COUNT` |
| 4 | Roles with at least two employees | `HAVING` |
| 5 | `InsertEmployee` stored procedure | Stored procedure with parameters |

Details: [docs/queries.md](docs/queries.md).

## Documentation

- [Requirements](docs/requirements.md) · [نیازمندی‌ها](docs/requirements.fa.md)
- [Database design](docs/database-design.md)
- [Data dictionary](docs/data-dictionary.md)
- [Queries](docs/queries.md)
- [Setup guide](docs/setup.md)
- [Known issues](docs/known-issues.md)
