# Queries

All queries are in [`../sql/02_queries.sql`](../sql/02_queries.sql). They use the older comma-separated join style (`FROM a, b WHERE a.x = b.x`), which is equivalent to `INNER JOIN`.

## 1. Cars in storage with full specifications
Joins `Car_Storage`, `Car`, `Car_Type`, `Engine`, `Gear_Box`, `Cooling_System` and `Suspention`.
**Returns:** car id, entry and exit dates, model, price, manufacture date, type, engine, gearbox, cooling system and suspension.
**Concepts:** multi-table join, column aliases.

## 2. Sales with car details and the registering employee
Joins `Sale_Location`, `Car`, `Employee` and `Company_Role`.
**Returns:** sale id, country, city, store, car model, manufacture date, price, registering employee id, full name (`Firstname + ' ' + Lastname`), phone, email and role.
**Concepts:** join, string concatenation.

## 3. Number of employees per role
Joins `Employee` and `Company_Role`, grouped by role.
**Returns:** role and employee count.
**Concepts:** `GROUP BY`, `COUNT(*)`.

## 4. Roles with at least two employees
Same as query 3, filtered with `HAVING COUNT(*) >= 2`.
**Concepts:** `HAVING` (filtering on aggregates).

## 5. Stored procedure `InsertEmployee`
Creates a procedure that inserts a row into `Employee` from parameters (`@Id`, `@Firstname`, `@Lastname`, `@Email`, `@Phone_Number`, `@Role_Id`).
Example call at the end of the script:

```sql
execute InsertEmployee 15,'Jerry','Kim',N'sfhh@gmail',09341215,3
```

**Concepts:** stored procedure, parameters.

> The `create procedure` statement needs its own batch (the script puts `go` before it). Running the script a second time fails because the procedure already exists and employee `15` is already inserted.
