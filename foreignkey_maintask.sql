create database academydb;

use academydb;

create table students(student_id int primary key,
first_name varchar(50) not null,last_name varchar(50),
email varchar(100) not null unique,dob date,
phone varchar(15));

desc students;

rename table students to learners;

alter table learners add column gender varchar(10);

alter table learners drop column phone;

alter table learners modify dob datetime;

alter table learners add constraint check(gender in 
("male","female","other"));

alter table learners modify last_name varchar(50) not null;

alter table learners modify last_name varchar(50) 
default "not provided";

alter table learners add unique (first_name,last_name);

desc learners;

alter table learners drop key first_name;

create table courses(course_id int primary key,
course_name  varchar(100) not null,
duration_months int check(duration_months>0));


create table enrollments(enroll_id int primary key,
student_id int,course_id int, enroll_date date not null,
foreign key (student_id) references learners(student_id)
on delete cascade,
foreign key (course_id) references courses(course_id)
on update cascade);

insert into learners(student_id,first_name,last_name,
email,dob,gender)
values
(1,"Abc","xyz","abc@gmail.com","2000-07-14","male"),
(2,"def","pqr","def@gmail.com","2000-06-23","female"),
(3,"hij","yui","hij@gmail.com","2000-05-16","female");

select * from learners;

insert into courses(course_id,course_name,duration_months)
values
(201,"DA",6),(202,"DE",10),(203,"DS",8);

select * from courses;

insert into enrollments(enroll_id,student_id,course_id,
enroll_date) values
(101,12,201,"2026-12-01");
# error 


insert into enrollments(enroll_id,student_id,course_id,
enroll_date) values(101,1,201,"2026-12-01"),
(102,3,202,"2026-11-10");

select * from enrollments;

delete from learners where student_id=3;

select * from learners;
select * from enrollments;

update courses set course_id=205 where course_id=201;

select * from courses;
select * from enrollments;

alter table enrollments add column status varchar(20)
default "active";

desc enrollments;

alter table enrollments add constraint check
(status in ("active","completed","dropped"));

alter table enrollments drop column status;

drop table enrollments;

create table enrollments(enroll_id int primary key,
student_id int,course_id int ,enroll_date date not null,
foreign key (student_id) references learners(student_id),
foreign key (course_id) references courses(course_id)
on update cascade);
