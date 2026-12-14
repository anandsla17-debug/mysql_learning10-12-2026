-- constraints =>primary key,foreign key ,default,null or not null,unquie key,check,auto_increment

use mysqllearning10;

create table employee(
emp_id int primary key auto_increment ,
working_time  varchar(20)  default "not assign time",
phoneno bigint   ,
emp_name varchar(100) not null,
age int constraint age_check check(18<=age),
constraint phone_unique unique key(emp_name)
);

insert into employee(phoneno,emp_name,age) value(1234567658,"mic",18);
insert into employee(phoneno,emp_name,age,working_time) value(1234567657,"kumar",18,"12:30");
insert into employee(emp_id,phoneno,emp_name,age,working_time) 
value(4,1234567659,"kumar",18,"12:30");
insert into employee(emp_id,phoneno,age,working_time) 
value(4,1234567659,18,"12:30");
-- desc or show
desc employee;
show create table employee;