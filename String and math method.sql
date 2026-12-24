
use mysqllearning10;
-- String
select reverse(staff_name) as name from staff_table;
select concat("name:",staff_name," ","role:",staff_role) as `name role` from staff_table;
select length(staff_name),staff_name from staff_table;
select replace(staff_name,"A","_") From staff_table;
select repeat(concat(staff_name," "),10) from staff_table;
select lpad(staff_id,5,"*") from staff_table;
select lpad(staff_name,15,"welecome, ") from staff_table;
select rpad(staff_name,15,"$") from staff_table;
select upper(staff_name) from staff_table;
select lower(staff_name),staff_name from staff_table where id=5;
select trim("          hello world  ")  as trim;
select "   hello  ";
select rtrim("   hello    ");
select ltrim("    hello    ");
select substr(staff_name,1,3) from staff_table;


-- math
select floor(5.9),round(5.4),ceil(6.1);
select floor(rand()*6+1) ;
select floor(rand()*6+1);
select pi();
select abs(-2);
select sqrt(100);
-- date and time
select now();
select date(now());
select year(now());
select year(staff_doj) from staff_table;
select time(now()) from staff_table;
select now();

