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