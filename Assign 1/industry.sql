create table Employees(
emp_id int primary key,
Name varchar(40) not null,
Email varchar (255) unique,
Salary int check (Salary>=0),
depart_id int
);
insert into Employees(emp_id,Name,Email,Salary,depart_id)
Values
(1,'Abbas','a@g.com',500000,10),
(2,'Abu Bakar','b@g.com',100000,11),
(3,'Hassan','c@g.com',50000,12);
select * from Employees