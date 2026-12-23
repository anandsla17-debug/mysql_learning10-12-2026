use mysqllearning10;
-- store procedures =>in =>input  ,out=>output,inout=>input output

-- in  
-- insert ,update=>1000 ,select=> particular

delimiter //
create procedure staff_table_prodcedure(in ids int, 
in staff_names varchar(50),
in staff_salarys double )
begin
insert into staff_table(id,staff_name,staff_salary) 
value(ids,staff_names,staff_salarys);
update staff_table set staff_salary=staff_salary+1000
 where id=ids;
 select * from staff_table where id=ids;

end //

delimiter ;

call staff_table_prodcedure(106, "mic",10000);

-- create
create table staff_timetracker(
id int,
staff_tracker datetime
);

-- insert =>tracker


delimiter //
create procedure  tracker( in ids int,in staff_ids int,in staff_dojs date,
in staff_names varchar(50),
in staff_salarys double,in staff_roles varchar(50))
begin
insert into staff_table(id,staff_id,staff_doj,staff_name,staff_salary,staff_role)
value(ids,staff_ids,staff_dojs,staff_names,staff_salarys,staff_roles);
insert into staff_timetracker(id,staff_tracker) value(ids,now());
select * from staff_timetracker where id=ids;
end //
delimiter ;
call tracker(107,1200,"2026-12-23","joe",25000,"HR");


-- out 

delimiter //
create procedure deletebyid( in ids int,out names varchar(50))
begin
select staff_name into names from staff_table where id=ids;
delete from staff_table where id =ids;
end //
delimiter ;

call deletebyid(105,@names);
select @names;


delimiter //
create procedure update_amount(in ids int,inout staff_salarys double )
begin
update staff_table set staff_salary=staff_salary+staff_salarys where id=ids;
select staff_salary into staff_salarys from staff_table where id=ids;
end //
delimiter ;

set @amount=1000;
call update_amount(1,@amount);
select @amount;


drop procedure update_amounts;