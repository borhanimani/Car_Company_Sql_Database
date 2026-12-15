# Known Issues and Improvement Ideas

This is an educational project. The SQL, ER diagram and image are published **exactly as they were submitted**; the points below describe their current limitations and what could be improved.

## Issues in the current scripts

| # | Where | Issue | Suggested fix |
|---|-------|-------|---------------|
| 1 | `Sale_Location` in `01_…sql` | The last line of the table definition ends with a comma before `)`, which is a syntax error in SQL Server | Remove the trailing comma |
| 2 | `Sale_Location.Registered_By` | The ER diagram shows Employee → Sale-Location, but no foreign key is declared | Add `constraint fk_sale_location_employee foreign key(Registered_By) references Employee(Id)` |
| 3 | `Employee.Phone_Number` | `int` holds at most 2,147,483,647 and drops leading zeros, so real phone numbers (e.g. `09123456789`) do not fit | Use `varchar(20)` |
| 4 | `Car.Price` | `float` is imprecise for money | Use `decimal(12,2)` |
| 5 | Employees 11 and 12 | Sample rows share the same email and phone; nothing prevents duplicates | Add `UNIQUE` constraints on `Email` (and phone) |
| 6 | Scripts | Not re-runnable: `CREATE DATABASE` fails if the database exists, `create procedure` fails if the procedure exists, and `execute InsertEmployee 15, …` violates the primary key on a second run | Use `IF DB_ID(...) IS NULL`, `CREATE OR ALTER PROCEDURE` and a new id |
| 7 | Table creation order in `Tables` script | `Car` references `Material`, so `Material` must come first (it does); keep this order if you reorganize | — |

## Requirements only partly covered

| Requirement | Current state |
|-------------|---------------|
| Part **price** and part **number** | `Material` has no price column and no separate part-number column (only `Id`) |
| Cars expire 10 years and parts 5 years after manufacture | Enforced only by the sample inserts (`DATEADD`), not by a constraint |
| Departments (production, quality control, assembly, design, …) | Only three sample roles are inserted (Worker, saler, engineer); more rows can be added to `Company_Role` |
| Car type "Sedan" | The type table is free text; the sample data uses Electric, SUV, Crossover and Race |

## Naming

- `Suspention` is spelled this way in the table and column names (the correct spelling is *Suspension*). It is kept unchanged so the SQL, queries and ER diagram stay consistent.
- Table names mix `Material_Type` and `material_Storage` capitalization. SQL Server is case-insensitive by default, so this works.

## Ideas for the future

- Add `CHECK` constraints for expiration dates
- Add indexes on foreign key columns
- Replace manual ids with `IDENTITY`
- Rewrite the queries with explicit `INNER JOIN … ON` syntax
- Add views (e.g. cars in storage) and more stored procedures
- Add a script that drops and recreates everything for easy testing
