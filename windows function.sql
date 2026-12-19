 use mysqllearning10;
 
 -- window function =>over() min,max,avg,sum,count,row_number,rank,
 -- dense_rank,ntile, 
 
 select staff_role,staff_doj,max(staff_salary) over() as max_salary from staff_table;
 select *,min(staff_salary) over(partition by staff_role) as min_salary from staff_table;
 select * ,sum(staff_salary) over(partition by staff_role) as total_salary from staff_table;
 select *,count(*) over (partition by staff_role) as total_count  from staff_table;
 select *,avg(staff_salary) over(partition by staff_role) as avg_salary from staff_table;
 -- 
 select *,count(*) over() from staff_table where staff_role="Developer";
 select *,count(staff_doj) over(partition by staff_role) as staff_group_role from staff_table ;
 
 -- rank and dense
 select *, rank() over(order by staff_salary desc) as rank_staff_salary from staff_table ;
 select *,
 dense_rank() over(order by staff_salary desc) as drank_salary from staff_table;
 
 --  row no
 select  row_number() over(order by staff_doj) as serial_no,
 id,staff_id,staff_doj,staff_name,staff_role from staff_table ;
 -- ntile
 select *,ntile(3) over(partition by staff_role) as staff_ntile from staff_table;
 
 select *,lead(staff_name) over() as staff_lead from staff_table;
  select *,lag(staff_name) over() as staff_lead from staff_table;
  
 -- aggreate function
 select count(*),staff_role from staff_table where staff_role="Developer";
 select count(*),staff_role from staff_table group by staff_role limit 1;
 
 