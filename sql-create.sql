-- create database

-- ddl -> data definition language (create,drop,trancate,alter)
-- create
 create database mysqllearning10;
 use mysqllearning10;
 -- create table
 create table studentfeedback(
 student_id int,
 age tinyint,
 phone bigint,
 clg varchar(50),
 gender char(1),
 `date` date -- data type column name assign =>
 );
 
 -- dml(data manuplatication language
 insert into studentfeedback value(1,20,1234562345,"abc clg","M","2026-10-02");
 
 -- dql
  select * from user; 
  select * from studentfeedback;