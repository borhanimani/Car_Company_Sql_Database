

--My_Project(Tables)

---------------------------------------creating database and tables

CREATE DATABASE My_Project

use My_Project

create table Company_Role(
	Id int,
	Role nvarchar(100),

	constraint pk_company_role primary key (Id)
)

create table Employee(
	Id int, 
	Firstname nvarchar(200) not null,
	Lastname nvarchar(200) not null,
	Email varchar(100) not null,
	Phone_Number int not null,
	Role_Id int,

	constraint pk_employee primary key (Id),
	constraint fk_role_id foreign key (Role_Id) references Company_Role(Id)
)

create table Material_Type(
	Id int,
	Type nvarchar(30) not null,

	constraint pk_material_type primary key(Id)
)

create table Material(
	Id int,
	Name nvarchar(30) not null,
	Type_Id int not null, 
	Date_of_Manufacture datetime not null,
	Expiration_Date datetime not null,
	Size int,

	constraint pk_material primary key(Id),
	constraint fk_material foreign key(Type_Id) references Material_Type(Id)
)

create table material_Storage(
	Id int,
	Material_Id int not null,
	Registered_By int not null,
	In_Date datetime not null,
	Out_Date datetime,

	constraint pk_material_storage primary key(Id),
	constraint fk_material_storage_id foreign key(Material_Id) references Material(Id),
	constraint fk_material_storage_employee foreign key(Registered_By) references Employee(Id)
)

create table Engine(
	Id int,
	Name varchar(50) not null,
	Details nvarchar(400) not null,

	constraint pk_engine primary key(Id)
)

create table Cooling_System(
	Id int,
	Name varchar(50) not null,
	Details nvarchar(400) not null,

	constraint pk_cooling_system primary key(Id)
)

create table Suspention(
	Id int,
	Name varchar(50) not null,
	Details nvarchar(400) not null,

	constraint pk_suspention primary key(Id)
)

create table Gear_Box(
	Id int,
	Name varchar(50) not null,
	Details nvarchar(400) not null,

	constraint pk_gear_box primary key(Id)
)

create table Car_Type(
	Id int,
	Type nvarchar(50) not null,

	constraint pk_car_type primary key(Id)
)

create table Car(
	Id int,
	Name nvarchar(50) not null,
	Type_Id int not null,
	Date_of_Manufacture datetime not null,
	Expiration_Date datetime not null,
	Price float not null,
	Engine_Id int not null,
	Gear_Box_Id int not null,
	Cooling_System_Id int not null,
	Suspention_Id int not null,
	Material_Id int not null,

	constraint pk_car primary key(Id),
	constraint fk_car_type foreign key(Type_Id) references Car_Type(Id),
	constraint fk_car_engine foreign key(Engine_Id) references Engine(Id),
	constraint fk_car_gear_box foreign key(Gear_Box_Id) references Gear_Box(Id),
	constraint fk_car_cooling_system foreign key(Cooling_System_Id) references Cooling_System(Id),
	constraint fk_car_suspention foreign key(Suspention_Id) references Suspention(Id),
	constraint fk_car_material foreign key(Material_Id) references Material(Id)
)

create table Car_Storage(
	Id int,
	Car_Id int not null,
	In_Date datetime not null,
	Out_Date datetime,
	Registered_By int not null,

	constraint pk_car_storage primary key(Id),
	constraint fk_storage_car_Id foreign key(Car_Id) references Car(Id),
	constraint fk_storage_employee foreign key(Registered_By) references Employee(Id)
)

create table Sale_Location(
	Id int,
	Country nvarchar(50) not null,
	City nvarchar(70) not null,
	Store nvarchar(40) not null,
	Car_Id int not null,
	Registered_By int not null,

	constraint pk_sale_location primary key(Id),
	constraint fk_sale_location_car_id foreign key(Car_Id) references Car(Id),
)

----------------------------inserting values to tables


--Company_Role
insert into Company_Role
(Id,Role)
values (1,'Worker')

insert into Company_Role
(Id,Role)
values (2,'saler')

insert into Company_Role
(Id,Role)
values (3,'engineer')


--Employee
insert into Employee
(Id,Firstname,Lastname,Email,Phone_Number,Role_Id)
values(11,'Laura','Smith','1er3@gmail',0912643124,2)

insert into Employee
(Id,Firstname,Lastname,Email,Phone_Number,Role_Id)
values(12,'Harry','Ben','1er3@gmail',0912643124,1)

insert into Employee
(Id,Firstname,Lastname,Email,Phone_Number,Role_Id)
values(13,'Rose','William','agdr3@gmail',091263452,3)

insert into Employee
(Id,Firstname,Lastname,Email,Phone_Number,Role_Id)
values(14,'Millo','Jef','a233@gmail',091263442,3)


--Material_type
insert into Material_Type
(id,Type) 
values (101,'Plastic')

insert into Material_Type
(id,Type) 
values (102,'Screw')


--Material
insert into Material
(Id,Name,Type_Id,Date_of_Manufacture,Expiration_Date,Size)
values (1001,'Screw #1',102,GETDATE(),DATEADD(YYYY,5,GETDATE()),10)

insert into Material
(Id,Name,Type_Id,Date_of_Manufacture,Expiration_Date,Size)
values (1002,'Plastic #4',101,GETDATE(),DATEADD(YYYY,5,GETDATE()),100)

insert into Material
(Id,Name,Type_Id,Date_of_Manufacture,Expiration_Date,Size)
values (1003,'Screw #2',102,GETDATE(),DATEADD(YYYY,5,GETDATE()),null)


--Material_Storage
insert into material_Storage
(Id,Material_Id,In_Date,Out_Date,Registered_By)
values(101,1002,GETDATE(),DATEADD(MM,3,GETDATE()),12)

insert into material_Storage
(Id,Material_Id,In_Date,Out_Date,Registered_By)
values(102,1001,GETDATE(),null,12)


--Engine 
insert into Engine
(Id,Name,Details)
values(1,'TUF1002','124HP 4000NM ...')

insert into Engine
(Id,Name,Details)
values(2,'AGG1002','200HP 6700NM ...')


--Cooling_System
insert into Cooling_System
(Id,Name,Details)
values(1,'Cold War cooling','3000P ajg fsss...')


--Suspention
insert into Suspention
(Id,Name,Details)
values(1,'Mc Fence','3425IT vv s443in...')


--Gear_Box
insert into Gear_Box
(Id,Name,Details)
values(1,'High T','3425IT Auto s44dg...')

insert into Gear_Box
(Id,Name,Details)
values(2,'Low F','DCT s33 s443idfn...')


--Car_Type
insert into Car_Type
(Id,Type)
values(1,'Electric')

insert into Car_Type
(Id,Type)
values(2,'SUV')

insert into Car_Type
(Id,Type)
values(3,'Crossover')

insert into Car_Type
(Id,Type)
values(4,'Race')


--Car
insert into Car
(Id,Name,Type_Id,Date_of_Manufacture,Expiration_Date,Price,Engine_Id,Gear_Box_Id,Cooling_System_Id,Suspention_Id,Material_Id)
values(1,'Lima s',2,GETDATE(),DATEADD(YYYY,10,GETDATE()),2400.00,1,1,1,1,1001)

insert into Car
(Id,Name,Type_Id,Date_of_Manufacture,Expiration_Date,Price,Engine_Id,Gear_Box_Id,Cooling_System_Id,Suspention_Id,Material_Id)
values(2,'Fiso h',1,GETDATE(),DATEADD(YYYY,10,GETDATE()),15000.00,2,1,1,1,1003)


--Car_Storage
insert into Car_Storage
(Id,Car_Id,In_Date,Out_Date,Registered_By)
values(101,1,GETDATE(),DATEADD(MM,3,GETDATE()),12)

insert into Car_Storage
(Id,Car_Id,In_Date,Out_Date,Registered_By)
values(102,2,GETDATE(),null,12)


--sale_Location
insert into Sale_Location
(Id,Country,City,Store,Car_Id,Registered_By)
values(1,'Korea','Hiju','Meliny',1,11)

insert into Sale_Location
(Id,Country,City,Store,Car_Id,Registered_By)
values(2,'Italy','Falimo','Holini',2,11)