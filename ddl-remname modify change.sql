--
use mysqllearning10;
create table product(
`product id` int,
product_name varchar(100),
product_code char(5),
product_qty int,
price double

);
-- data definiton language
-- alter add column
alter table product add column company_name varchar(150);
alter table product add column ex_date date after product_name; -- specify where the column should add after which column and (first) is also used
-- alter rename table and column
rename table product to products;
alter table products rename column price to product_price;

-- modify data=>datatype  change=> column name and datatype

alter table products modify column `product id` varchar(100);
alter table products change column product_code code varchar(10);
desc products;

-- truncate use to erase all records 
truncate studentfeedback;
drop table employee;

alter table products drop product_qty;











-- ddl(data definition language)

