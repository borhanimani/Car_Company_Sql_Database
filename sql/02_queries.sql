
--My_Project(Queries)


use My_Project

--Query
select cs.Id as Car_Id, 
	cs.In_Date, 
	cs.Out_Date, 
	c.Name as Model,
	c.Price as Price, 
	c.Date_of_Manufacture, 
	ct.Type, 
	e.Name as Engine_Name, 
	gb.Name as Gear_Box, 
	cools.Name as Cooling_System, 
	s.Name as Suspention

from Car_Storage cs, 
	Car c, 
	Car_Type ct, 
	Engine e, 
	Gear_Box gb, 
	Cooling_System cools, 
	Suspention s

where cs.Car_Id = c.Id 
	and c.Type_Id = ct.Id 
	and c.Engine_Id = e.Id
	and c.Gear_Box_Id = gb.Id
	and c.Cooling_System_Id = cools.Id
	and c.Suspention_Id = s.Id


--Query
select sl.Id as sale_Id,
	sl.Country,
	sl.City,
	sl.Store,
	c.Name as Car_Model,
	c.Date_of_Manufacture,
	c.Price,
	sl.Registered_By,
	e.Firstname +' '+ e.Lastname as Fullname,
	e.Phone_Number,
	e.Email,
	cr.Role

from Sale_Location sl,
	Car c,
	Employee e,
	Company_Role cr

where sl.Car_Id = c.Id
	and sl.Registered_By = e.Id
	and e.Role_Id = cr.Id


--Query
select cr.Role,
	COUNT(*) as Number_of_Employees

from Employee e,
	Company_Role cr

where e.Role_Id = cr.Id

group by cr.Role


--Query
select cr.Role,
	COUNT(*) as Number_of_Employees

from Employee e,
	Company_Role cr

where e.Role_Id = cr.Id

group by cr.Role
having COUNT(*) >= 2


--Query
go
create procedure InsertEmployee
	@Id int,
	@Firstname nvarchar(200),
	@Lastname nvarchar(200),
	@Email nvarchar(100),
	@Phone_Number int,
	@Role_Id int
as
insert into Employee
(Id,Firstname,Lastname,Email,Phone_Number,Role_Id)
values(@Id,@Firstname,@Lastname,@Email,@Phone_Number,@Role_Id)


--Query
execute InsertEmployee 15,'Jerry','Kim',N'sfhh@gmail',09341215,3

