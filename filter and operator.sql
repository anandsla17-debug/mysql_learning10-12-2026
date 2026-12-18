-- operator  and filter  and or xor 
use mysqllearning10;
select * from staff_table 
where staff_name="anand" and  staff_role="developer";
 -- it will same column in single row display
select * from staff_table where staff_name="mic" or staff_role="Hr";

select * from staff_table
 where staff_name="anand" xor staff_id="1002";
 select * from staff_table where id=1 xor staff_name="anand";

   