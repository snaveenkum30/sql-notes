-- constrains=> primary key, foreign key, default,null or not null, unique key,check,auto_increment

use mysqllearning10;

create table workers(
wrk_id int primary key auto_increment ,
working_time varchar(20) default "not assigned time",
phone_no bigint unique key,
wrk_name varchar(100) not null,
age int check(18<=age)
-- constrains phone_unique unique key(wrk_name)
);
insert into workers(phone_no,wrk_name,age,working_time) value(1234567899,"kumar",28,"12:30");


desc workers;