-- transaction control language (rollback save point commit)
start transaction;
use mysqllearning10;
insert into studentfeedback(student_id,age) values (1,"23");
savepoint insert1;
insert into studentfeedback(phone,clg) values (23,"56");
savepoint insert2;
update studentfeedback set age=27 where phone=22;
savepoint update1; 


desc studentfeedback;