create schema new;
use new;
create table employee(
e_id int,
e_name varchar(25),
city varchar(25)
);
insert into employee values(1,'Benny','coimbatore');
insert into employee values(2,'Beril','chennai'),(3,'Rio','madurai'),(4,'Nancy','gujarat');
insert into employee values(5,'Steve','chennai');
select * from employee;

#conditions
select * from employee where city='chennai';
select e_name from employee where city='chennai';

#ALTER
alter table employee add age int;
select * from employee;

#update
update employee set age=21 where e_id=1;
update employee set age=21 where e_id=2;
update employee set age=19 where e_id=3;
update employee set age=20 where e_id=4;
update employee set age=20 where e_id=5;
select * from employee;

create table employee1(
e_id int,
e_name varchar(25),
city varchar(25)
);	
drop table employee1;
select * from employee1;

create table student(
e_id int,
e_name varchar(25),
gender varchar(25),
course varchar(25),
fees int
);	
insert into student values(1,'Mala','female','csc',20000),(2,'steve','male','csc',20000),(3,'bella','female','ece',15000),(4,'mahi','male','civil',10000);
select*from student;
select * from student where fees>=15000;
select * from student where gender='male';
select * from student where gender='female';
select*from student;
delete from student where e_id=2;
show tables;
describe employee;
describe student;

# employee table logical query
select * from employee where city='chennai' and age=21; #and
select * from employee where city='chennai' or age=21; #or
select * from employee where not city='chennai';#not
select * from employee where not city='chennai' and (age=21 or city='madurai');#combain

#like operator
select * from employee where city like 'm%';
select * from employee where city like '%i';
select * from employee where city like 'm%i';

select * from employee where city in ('chennai','madurai');#in
select * from employee where city not in ('chennai','madurai');#not in

select e_id as id,e_name as name from employee;#aliases

#groupby
select min(age) as small from employee;
select max(age) as large from employee;
select count(age) from employee;
select avg(age) from employee;
select sum(e_id) from employee;

#orderby-sort the results
select*from employee order by e_name;
select*from employee order by e_name desc;

#stored procedure
delimiter //
create procedure getemployee()
begin
	select*from employee;
end//
delimiter ;
call getemployee();




