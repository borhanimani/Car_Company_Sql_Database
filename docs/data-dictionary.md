# Data Dictionary

Source: [`../sql/01_schema_and_sample_data.sql`](../sql/01_schema_and_sample_data.sql). PK = primary key, FK = foreign key.

## Company_Role
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| Id | int | PK | Role identifier |
| Role | nvarchar(100) | | Role name (e.g. Worker, saler, engineer) |

## Employee
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| Id | int | PK | Employee identifier |
| Firstname | nvarchar(200) | NOT NULL | First name |
| Lastname | nvarchar(200) | NOT NULL | Last name |
| Email | varchar(100) | NOT NULL | Email address |
| Phone_Number | int | NOT NULL | Phone number |
| Role_Id | int | FK → Company_Role(Id) | Employee's role |

## Material_Type
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| Id | int | PK | Type identifier |
| Type | nvarchar(30) | NOT NULL | Type name (e.g. Plastic, Screw) |

## Material
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| Id | int | PK | Material identifier |
| Name | nvarchar(30) | NOT NULL | Material / part name |
| Type_Id | int | NOT NULL, FK → Material_Type(Id) | Material type |
| Date_of_Manufacture | datetime | NOT NULL | Manufacture date |
| Expiration_Date | datetime | NOT NULL | Expiration date (manufacture + 5 years) |
| Size | int | NULL allowed | Size, if applicable |

## material_Storage
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| Id | int | PK | Record identifier |
| Material_Id | int | NOT NULL, FK → Material(Id) | Stored material |
| Registered_By | int | NOT NULL, FK → Employee(Id) | Employee who registered the record |
| In_Date | datetime | NOT NULL | Date the material entered storage |
| Out_Date | datetime | NULL allowed | Date it left storage (NULL = still stored) |

## Engine / Cooling_System / Suspention / Gear_Box
The four tables share the same structure.

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| Id | int | PK | Identifier |
| Name | varchar(50) | NOT NULL | Model / name |
| Details | nvarchar(400) | NOT NULL | Technical details |

## Car_Type
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| Id | int | PK | Identifier |
| Type | nvarchar(50) | NOT NULL | Type name (Electric, SUV, Crossover, Race, …) |

## Car
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| Id | int | PK | Car identifier |
| Name | nvarchar(50) | NOT NULL | Car model name |
| Type_Id | int | NOT NULL, FK → Car_Type(Id) | Car type |
| Date_of_Manufacture | datetime | NOT NULL | Manufacture date |
| Expiration_Date | datetime | NOT NULL | Expiration date (manufacture + 10 years) |
| Price | float | NOT NULL | Price |
| Engine_Id | int | NOT NULL, FK → Engine(Id) | Engine |
| Gear_Box_Id | int | NOT NULL, FK → Gear_Box(Id) | Gearbox |
| Cooling_System_Id | int | NOT NULL, FK → Cooling_System(Id) | Cooling system |
| Suspention_Id | int | NOT NULL, FK → Suspention(Id) | Suspension |
| Material_Id | int | NOT NULL, FK → Material(Id) | Material used |

## Car_Storage
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| Id | int | PK | Record identifier |
| Car_Id | int | NOT NULL, FK → Car(Id) | Stored car |
| In_Date | datetime | NOT NULL | Date the car entered storage |
| Out_Date | datetime | NULL allowed | Date it left storage (NULL = still stored) |
| Registered_By | int | NOT NULL, FK → Employee(Id) | Employee who registered the record |

## Sale_Location
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| Id | int | PK | Record identifier |
| Country | nvarchar(50) | NOT NULL | Destination country |
| City | nvarchar(70) | NOT NULL | Destination city |
| Store | nvarchar(40) | NOT NULL | Destination store |
| Car_Id | int | NOT NULL, FK → Car(Id) | Car sent |
| Registered_By | int | NOT NULL | Employee who registered the record (no FK declared; see [known-issues.md](known-issues.md)) |

## Sample data

The script inserts 3 roles, 4 employees, 2 material types, 3 materials, 2 material-storage records, 2 engines, 1 cooling system, 1 suspension, 2 gearboxes, 4 car types, 2 cars, 2 car-storage records and 2 sale locations. All data is fictional.
