-- constrains=> primary key, foreign key, default,null or not null, unique key,check,auto_increment

use mysqllearning10;

create table workers(
wrk_id int primary key auto_increment ,
working_time varchar(20) default "not assigned time",
phone_no  bigint unique key,
wrk_name varchar(100) not null,
age int check(18<=age)
-- constrains phone_unique unique key(phone_no)
);
insert into workers(phone_no,wrk_name,age,working_time) value(1234567899,"kumar",28,"12:30");


desc workers;
show create table workers;
-- alter and drop
-- modify=>not null or null 
alter table workers modify column wrk_name varchar(100) null;
-- default can remove by using drop 
alter table workers alter column working_time drop default;
alter table workers modify column working_time varchar(20) default "not assigned";

-- check contrains(-- in check while droping whw have to check the contraint name in show table and we should mention in the query)
alter table workers drop constraint workers_chk_1;
alter table workers add constraint `age new` check(18<=age);
-- unique key
alter table workers drop index phone_no;
alter table workers add constraint phone_unique unique key (phone_no); 
-- modify add auto_increment  or remove auto_increment -- while droping auto_increment 
alter table workers modify column wrk_id int null;
alter table workers modify column wrk_id int auto_increment;

-- primary key drop and add ( while dropping primary key and then we have to drop auto_incremnt and then again null should be mentioned with null we connot drop auto incremnt)
alter table workers drop primary key;
alter table workers add primary key(wrk_id);