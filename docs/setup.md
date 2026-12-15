# Setup Guide

## Requirements

- Microsoft SQL Server (any edition, e.g. Express or Developer)
- SQL Server Management Studio (SSMS)
- *Optional:* ER-Assistant, only if you want to edit `diagrams/er-diagram.erd`

## Steps

1. Open SSMS and connect to your SQL Server instance.
2. Open `sql/01_schema_and_sample_data.sql` and execute it (**F5**). It creates the `My_Project` database, the tables and the sample data.
3. Refresh **Databases** in Object Explorer to see `My_Project`.
4. Open `sql/02_queries.sql` and run the statements you want. Select a statement and press **F5** to run only that part.
5. Run the `create procedure` block (starting at `go`) only once before calling `InsertEmployee`.

## Starting over

To recreate the database, drop it first:

```sql
USE master;
DROP DATABASE My_Project;
```

then run `01_schema_and_sample_data.sql` again.

## Before you run

Read [known-issues.md](known-issues.md). In particular, the `Sale_Location` table definition in the schema script ends with a trailing comma, which SQL Server may reject.
