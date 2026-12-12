   

-- ddl->data defination language (create,drop,trancate,alter)
-- create
-- create database
create database mysqllearning10;
use mysqllearning10;
-- create table  
create table studentfeedback(
student_id int primary key,
age tinyint,
phone bigint,
clg varchar(50),
`student gender` char(1), -- space ``
`date` date -- data type  column name assign => ``
);

create table user(
username varchar(100),
phone_no bigint
);
-- dml(data manuplication language
-- store all column
insert into studentfeedback
 value(1,20,1234543566,"abc clg","M","2026-10-02");
insert into studentfeedback(student_id,phone) value(1,34543223454);

insert into studentfeedback
 values(3,25,1234543566,"abc clg","M","2026-10-02"),
 (4,45,2345673865,"hj clg","F","2026-10-23");
-- dql(data query language)
select * from user;
select * from studentfeedback;

-- dml  update
set sql_safe_updates=0;-- 1=>enable 0=>disable -- without primary key  and unquie key

update studentfeedback set age=27 where student_id=1;
update studentfeedback set student_id=10 where age=25;
update studentfeedback set clg="tamil clg",date="2026-11-11" ,age=35,student_id=10 where student_id=1;
-- delete
delete from studentfeedback where student_id=10;
delete from studentfeedback where `student gender`="F";
-- alter =>ddl
alter table studentfeedback add primary key(student_id);

-- drop primary key
alter table studentfeedback drop primary key;

insert into studentfeedback (student_id,phone) value(1,2345432345); 

-- dql=>(data query language)
select * from studentfeedback where student_id=3;
select * from studentfeedback where age=45;
select * from studentfeedback where student_id=4 and `student gender`="M";
select * from studentfeedback where student_id=4 or `student gender`="M";

-- col and row
select student_id,age,phone from studentfeedback where student_id=3;

