create database task2
use task2
create table employees (emp_id int,emp_name varchar(20),depart varchar(20),salary int,age int,
city varchar(20),joining_date date)
select * from employees
insert into employees values(1,"Suresh","IT",75000,32,"Bangalore","2020-06-15"),
insert into employees values(2,"Saranya","HR",42000,29,"Chennai","2021-03-10"),(3,"Ramesh","FInance",68000,35,"Mumbai","2019-11-01"),
insert into employees values(4,"Sneha","IT",55000,27,"Hyderabad","2022-07-20"),
(5,"Arun","HR",38000,31,"Bangalore","2023-01-01"),
insert into employees values(6,"Karthika","IT",92000,34,"Chennai","2022-02-18"),
(7,"Priya","Finance",46000,26,"Chennai","2022-02-18")
insert into employees values(8,"Sathya","IT",60000,28,"Bangalore","2021-12-30"),(9,"Ravi","Sales",50000,33,"COimbatore","2020-04-25"),
(10,"Sunitha","Sales",82000,36,"Chennai","2017-08-14")

				-- task2 test question and ans --
delete from employees where depart="Sales" or age<=28  -- showing that are using safe update mode and you tried to update a table like that
delete from employees where age>38					   -- showing that are using safe update mode and you tried to update a table like that 
select * from employees where depart="HR" or age=30    -- showing the HR values only
select * from employees where depart in("HR","Sales","IT")  and salary>60000   -- showing only the it sales values
select * from employees where depart="IT" or salary=70000
select * from employees where depart="HR" or "Sales"        -- showing only the HR values not sales
select * from employees where salary>=50000
select * from employees where emp_id in(2,4,7)
select * from employees where salary<=45000
select * from employees where salary between 50000 and 80000
select * from employees where name like "%a"				-- dont know the meaning
select * from employees where name like"P__%"			    -- dont know the meaning
select distinct * from employees							-- not showing the 7th value
select distinct salary from employees
select * from employees order by salary desc
select count(salary) from employees
select sum(salary) as total from employees
select avg(salary) as total from employees
select max(salary) from employees
	
							-- the end --
                            
                            -- task next test question --
alter table employees change column salary salary decimal(10,2)
update employees set city="Chennai" where emp_id>3
update employees set salary=(salary*1.10) where department="IT"
select * from employees order by salary desc limit 5 			-- it shows the result on rt;y
select * from employees where joining_date<2022-01-01 and salary>40000   -- its show the zero result
select * from employees where emp_name like "S__%a"    -- it show the data of name start with s and the third letter must a 
select * avg(salary) as avg_salary,depart from employees group by depart having avg_salary>5000  -- it shows the error
select * from employees order by joining_date asc   -- it shows the date in ascending order 
select * from employees order by joining_date desc limit 1 -- it shows the data of the join date in asc
select * from employees where emp_name like "%ra%" and salary between 30000 and 60000  -- it doubts me
select min(salary) as min_salary, max(salary) as max_salary, depart from employees
group by department having min(salary)-max(salary>40000    -- it shows the error
select depart,salary from employees order by depart asc,salary desc -- it shows the asc by depart and salary by desc