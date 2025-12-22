create database tco_company_db;
use tco_company_db;
create table department(dept_id int primary key, dept_name varchar(50), location varchar(50));
create table employee(emp_id int primary key, emp_name varchar(50), dept_id int, salary decimal(10,2), join_date date, status varchar(20), foreign key(dept_id) references department(dept_id));
create table project(project_id int primary key, project_name varchar(50), dept_id int, start_date date, budget decimal(12,2), foreign key(dept_id) references department(dept_id));

insert into department values
(10, "HR", "Pune"),
(20, "IT", "Bangalore"),
(30, "Finance", "Mumbai"),
(40, "Marketing", "Delhi");

insert into employee values
(101, "Aarav", 20, 75000, "2021-06-15", "Active"),
(102, "Neha", 10, 50000, "2020-03-10", "Active"),
(103, "Karan", 30, 68000, "2019-11-01", "Inactive"),
(104, "Riya", 20, 82000, "2022-01-20", "Active"),
(105, "Manisha", 40, 60000, "2018-07-25", "Active"),
(106, "Sneha", 10, 48000, "2023-02-14", "Active"),
(107, "Vikram", 30, 90000, "2017-09-05", "Inactive");

insert into project values
(201, "HR Analytics", 10, "2023-01-01", 300000),
(202, "AI Platform", 20, "2022-08-15", 1200000),
(203, "Budget Planning", 30, "2021-04-10", 5000000),
(204, "Ad Campaign", 40, "2023-03-05", 400000);

#1. 
select emp_name, salary, join_date from employee 
where salary > (select avg(salary) from employee where join_date < "2021-01-01");

#2. 
select emp_name,dept_name from employee e
inner join department
on department.dept_id = e.dept_id
where salary > (select avg(salary) from employee where dept_id = e.dept_id group by dept_id);


#3. 
select emp_name, salary from employee
where salary > any(select min(salary) from employee group by dept_id);

#4. 
select dept_name from department
inner join employee e
on department.dept_id = e.dept_id
where max(salary) > (select avg(salary) from employee where dept_id = e.dept_id group by dept_id);

#5.


#6.
select emp_name from employee
where length(emp_name) > (select avg(length(emp_name)) from employee);

#7.
select emp_name, salary, dept_name from employee
inner join department
on department.dept_id = employee.dept_id
where round(salary) in(select round(avg(salary)) from employee group by dept_id);

#8. 
select emp_name, join_date from employee
where join_date = (select join_date from employee order by salary desc limit 1);

#9. 



#10. 
select dept_name from department
inner join employee
on department.dept_id = employee.dept_id
where (max(salary) - min(salary))  > 30000;

#11.
select emp_name, dept_name, location from department
inner join employee
on department.dept_id = employee.dept_id
inner join project
on department.dept_id = project.dept_id
where 

#12.
select emp_name,dept_name,project_name,budget from employee
inner join department
on department.dept_id = employee.dept_id
inner join project
on project.dept_id = department.dept_id
where budget > any(select avg(budget) from project);

#13.
select emp_name, dept_name, project_name, start_date from department
inner join employee
on department.dept_id = employee.dept_id
inner join project
on department.dept_id = project.dept_id
where start_date not between ("2023-01-01" , "2023-12-31");

#14.
select dept_name,sum(budget) from project
inner join department
on department.dept_id = project.dept_id


#15.
select emp_name,project_name from department
inner join employee
on department.dept_id = employee.dept_id
inner join project
on department.dept_id = project.dept_id
where salary > (budget/10);

#16.
select emp_name, salary from employee
inner join department
on department.dept_id = employee.dept_id
where salary > all(select salary from employee where dept_name = "HR");

#17.


#18.
select emp_name,salary from employee
where salary = any(select max(salary) from employee group by dept_id);

#19. 


#20.
select emp_name,salary from employee e
where salary < (select avg(salary) from employee where dept_id = e.dept_id  group by dept_id);

#21.
select emp_name,salary,dept_name from employee
inner join department
on department.dept_id = employee.dept_id
where salary > (select avg(salary) from employee where employee.dept_id = department.dept_id group by dept_id);

#22.


#23.
select emp_name,salary from employee
where salary in(select max(salary) from employee group by dept_id);

#24.
select emp_name,salary,dept_id from employee
where 

#25.
select emp_name,salary from employee
inner join department
on department.dept_id = employee.dept_id
where salary > (select avg(salary) from employee where department.location = "Pune");

#26.
start transaction;
update employee
set salary = salary / 1.10
where dept_id = 20;
rollback;

#27.
start transaction;
delete from employee where join_date < "2019-01-01";
savepoint s1;
rollback;
commit;

#28.

#29.
update employee
set salary = salary * 1.10
where dept_id = 10;
commit;

-- Salary of employees from dept_id "10" has been updated by 10% and saved permantely --

#30.
rollback to s1;
