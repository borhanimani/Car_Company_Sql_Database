# Database Design

Database name: `My_Project` · Engine: Microsoft SQL Server (T-SQL)

## Entities

| Group | Tables |
|-------|--------|
| People | `Company_Role`, `Employee` |
| Parts / materials | `Material_Type`, `Material`, `material_Storage` |
| Car components | `Engine`, `Gear_Box`, `Cooling_System`, `Suspention` |
| Cars | `Car_Type`, `Car`, `Car_Storage` |
| Sales | `Sale_Location` |

12 tables in total. Full column list: [data-dictionary.md](data-dictionary.md).

## Relationships

All relationships are one-to-many (the "one" side is on the left).

| Parent (1) | Child (N) | Foreign key | Meaning |
|-----------|-----------|-------------|---------|
| `Company_Role` | `Employee` | `Employee.Role_Id` | An employee has a role |
| `Employee` | `Car_Storage` | `Car_Storage.Registered_By` | Employee who registered a car entry/exit |
| `Employee` | `material_Storage` | `material_Storage.Registered_By` | Employee who registered a material entry/exit |
| `Employee` | `Sale_Location` | `Sale_Location.Registered_By` | Employee who registered the sale *(see note)* |
| `Material_Type` | `Material` | `Material.Type_Id` | A material has a type |
| `Material` | `material_Storage` | `material_Storage.Material_Id` | Storage records of a material |
| `Material` | `Car` | `Car.Material_Id` | Main material used by a car |
| `Car_Type` | `Car` | `Car.Type_Id` | A car has a type |
| `Engine` | `Car` | `Car.Engine_Id` | A car has an engine |
| `Gear_Box` | `Car` | `Car.Gear_Box_Id` | A car has a gearbox |
| `Cooling_System` | `Car` | `Car.Cooling_System_Id` | A car has a cooling system |
| `Suspention` | `Car` | `Car.Suspention_Id` | A car has a suspension |
| `Car` | `Car_Storage` | `Car_Storage.Car_Id` | Storage records of a car |
| `Car` | `Sale_Location` | `Sale_Location.Car_Id` | Where a car is sent |

> **Note:** the ER diagram shows the `Employee → Sale_Location` relationship, but the SQL script does not declare a foreign key for `Sale_Location.Registered_By`. See [known-issues.md](known-issues.md).

## ER diagram (text version)

The image [`../diagrams/er-diagram.png`](../diagrams/er-diagram.png) is the original diagram. The Mermaid version below follows the SQL script and renders directly on GitHub.

```mermaid
erDiagram
    Company_Role ||--o{ Employee : "has a"
    Employee ||--o{ Car_Storage : manages
    Employee ||--o{ material_Storage : manages
    Employee ||--o{ Sale_Location : manages
    Material_Type ||--o{ Material : "has a"
    Material ||--o{ material_Storage : manages
    Material ||--o{ Car : "has a"
    Car_Type ||--o{ Car : "has a"
    Engine ||--o{ Car : "has a"
    Gear_Box ||--o{ Car : "has a"
    Cooling_System ||--o{ Car : "has a"
    Suspention ||--o{ Car : "has a"
    Car ||--o{ Car_Storage : manages
    Car ||--o{ Sale_Location : "has a"
```

## Design decisions

- **Lookup tables** (`Car_Type`, `Engine`, `Gear_Box`, `Cooling_System`, `Suspention`, `Material_Type`, `Company_Role`) keep descriptive values in one place and avoid repeating text in `Car`, `Material` and `Employee`.
- **Separate storage tables** (`Car_Storage`, `material_Storage`) record each entry and exit as its own row, with `In_Date`, a nullable `Out_Date` (`NULL` = still in storage) and the employee who registered it.
- **Expiration dates** follow the requirements: cars expire 10 years and materials 5 years after manufacture. The sample data sets them with `DATEADD`.
- **Optional data** is nullable: `Material.Size` and `Out_Date`.
- **Primary keys** are plain `int` values supplied by the user (no `IDENTITY`), and every key is a named constraint (`pk_…`, `fk_…`).
- **Out-of-scope data** (buyers, production counts, partner companies) is deliberately absent, as the requirements say.

## ER diagram vs. SQL naming

The diagram shows readable attributes such as `Type`, `Engine` or `Gear-Box` inside `Car`; in SQL these are foreign key columns (`Type_Id`, `Engine_Id`, `Gear_Box_Id`, …). Hyphens in diagram names (`Car-Storage`) correspond to underscores in SQL (`Car_Storage`).
