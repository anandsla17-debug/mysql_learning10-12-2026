-- table 
use mysqllearning10;
create table product(
`product id` int,
product_name varchar(100), -- manago=>6
product_code char(5),
product_qty  int,
price double
);

-- ddl(data defination language) create ,drop ,truncate,alter=>modify,change,rename
-- alter  add column
alter table product add column company_name varchar(150);  -- add  last  column
alter table product add column ex_date date after product_name; -- specify column after provide column
alter table product add column package_date date first; -- add first column



-- alter rename  table rename  and column
-- table name
rename table user to users;
rename table products to product;
-- column name
alter table product rename column price to product_price;

 -- modify=> datatype   change => column name and datatype
 
 alter table product modify column `product id` varchar(100);
 alter table product modify column  ex_date text; -- 65535
 -- change column name and datatype
 alter table product change column product_code  code varchar(10);
 alter table product change column product_price price float;
 
 desc product; -- table in column datatype
 show create table product;

-- truncate easy all record
truncate studentfeedback; -- fast
delete from studentfeedback; -- slow   -- safe => disable 
-- drop 
drop table users;
alter table product  drop column ex_date;

-- exist column position =>modify or change
alter table product modify column code varchar(10) first;
alter table product modify column price float after product_name;
alter table product change column price prices double after code;

