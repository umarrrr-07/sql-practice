#DDL - DATA DEFINITION LANGUAGE

#CREATE
#CREATE DATABASE

#CREATE DATABASE DATABASENAME;
create database db100;

use db100;
# create table w/o constraints
#syntax
#create table tablename(col1name dt , col2name dt....colNname dt);
create table student
(sid int , sname varchar(50) , city varchar(100) , dob date , fees decimal(10,2)
, mobile varchar(20));

desc student; 

#rename
#rename table tableoldname to tablenewname;

rename table student to stu;
desc stu;