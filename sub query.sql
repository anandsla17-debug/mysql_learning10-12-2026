use mysqllearning10;

 -- two query => result sub query => update,select,delete
 select max(staff_salary) from staff_table;
 select min(staff_salary) from staff_table;
 create view secondminsalary as  select * from staff_table 
 where staff_salary>
 (select min(staff_salary) from staff_table) order by staff_salary asc  ;
 
 -- second join person
 select  min(staff_doj) from staff_table;
 
 
 select * from staff_table 
 where staff_doj >(select min(staff_doj) from staff_table) order by  staff_doj;
 
 --  2 to n =>id  
  select * from staff_table 
 where id>(select min(id) from staff_table) order by  id;
 
 
 -- first 3 min salary
 select * from staff_table order by staff_salary desc limit 3;
-- Find employees earning more than average salary
select * from staff_table 
where staff_salary>(select avg(staff_salary) from staff_table) ;
select avg(staff_salary) from staff_table;
select * from staff_table where staff_salary<(select avg(staff_salary) from staff_table) order by staff_salary desc;

-- update delete select =>two query =>subquery
select max(staff_salary) as max_salary from staff_table;

set sql_safe_updates=0;

update staff_table set staff_salary=staff_salary-10000 
where staff_salary=(select max(staff_salary) from
(select staff_salary from
 staff_table)
 as salary);
 
 -- first  doj => today date
 select * from staff_table  order by staff_salary asc limit 1;
 
 update staff_table set staff_doj="2026-12-22"
 where staff_doj=(select staff_doj from 
 (select staff_doj from staff_table  order by staff_doj asc limit 1) as doj);

-- min salary update =>  salary 1000 increment
update staff_table set staff_salary=staff_salary+1000 
where staff_salary
=(select min(staff_salary) from (select staff_salary from staff_table) as salary);


   update staff_table set staff_role="HR" where id=(select id from
    (select id from staff_table order by staff_id desc limit 1)
    as find_id);

-- min
delete from staff_table where staff_salary=(select min(staff_salary) from
( select staff_salary from staff_table) as salary);
select min(staff_salary) from staff_table;
delete from staff_table where staff_salary=(select staff_salary from
(select staff_salary from staff_table order by staff_salary asc limit 1) as salary);




-- explain
update staff_table set staff_salary=staff_salary-10000 
where staff_salary=(select max(staff_salary) from
(select staff_salary from
 staff_table)
 as salary);
 

