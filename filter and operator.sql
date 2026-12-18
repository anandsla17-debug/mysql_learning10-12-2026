-- operator  and filter  and or xor 
use mysqllearning10;
select * from staff_table 
where staff_name="anand" and  staff_role="developer" ;
 -- it will same column in single row display
select * from staff_table where staff_name="mic" or staff_role="Hr";
-- it will same column in single row and different row it true =>do not in table false
select * from staff_table
 where staff_name="anand" xor staff_id="1002";
 select * from staff_table where id=1 xor staff_name="anand";
 -- it will not same column in single row and different row it true=> do not table false

   select * from staff_table 
where staff_name="anand" and  staff_role="developer" 
 or id=2  xor staff_salary=45000;
 
 -- between , in ,not in => multi data select
 select * from staff_table where id in(1,2,3);
 select * from staff_table where id not in(1,2,3);
 select * from staff_table where staff_role
 not in("developer","manager");
 
 select * from staff_table where id between 1 and 10;
 select * from staff_table where staff_salary between 40000 and 50000;

set sql_safe_updates=0;
update staff_table set staff_salary=staff_salary - 10000 
where staff_salary between 50000 and 60000;


 
 