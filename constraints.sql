-- constraints =>primary key,foreign key ,default,null or not null,unquie key,check,auto_increment

use mysqllearning10;

create table employee(
emp_id int primary key auto_increment ,
working_time  varchar(20)  default "not assign time",
phoneno bigint   ,
emp_name varchar(100) not null,
age int constraint age_check check(18<=age),
constraint phone_unique unique key(phoneno)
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

-- alter and then drop
-- modify  =>not null or null
alter table employee modify column emp_name varchar(100)  null;
alter table employee modify column emp_name varchar(100) not null;
-- default
-- drop
alter table employee alter column working_time  drop default;
alter table employee modify column working_time varchar(20) default "not provide time";
-- check contraints
alter table employee drop constraint age_check;
alter table employee add constraint `age new` check(18<=age);
alter table employee drop constraint age_new; -- check

-- unique key 
alter table employee drop index phone_unique; -- unquie key  index

alter table employee add constraint phone_unique unique key(phoneno);
alter table employee add constraint unique_name unique key(emp_name);
-- modify add auto_increment or remove auto_increment
alter table employee modify column emp_id int null ;
alter table employee modify column emp_id int auto_increment;

alter table employee drop primary key;

alter table employee add primary key(emp_id);