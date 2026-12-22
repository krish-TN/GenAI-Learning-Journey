CREATE DATABASE AmazonDB;

USE AmazonDB;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary INT,
    city VARCHAR(30)
);

INSERT INTO employees VALUES
(101, 'Arun', 'IT', 50000, 'Chennai'),
(102, 'Priya', 'HR', 35000, 'Bangalore'),
(103, 'Kumar', 'IT', 60000, 'Chennai'),
(104, 'Divya', 'Finance', 45000, 'Madurai'),
(105, 'Ravi', 'HR', 30000, 'Chennai'),
(106, 'Meena', 'Finance', 55000, 'Bangalore'),
(107, 'Suresh', 'IT', 40000, 'Madurai'),
(108, 'Anu', 'Finance', 70000, 'Chennai');

select * from employees;

-- to fing avg salary
select avg(salary) from employees;

-- find the employees salary more then avg
select * from employees
where salary > (select avg(salary) from employees);

-- find the employees salary who get maximum
select * from employees
where salary = (select max(salary) from employees);

-- retrive hr and it department
select distinct department, city from employees where city = 'chennai';

-- find the dep in chennai
select distinct department from employees
where department in 
(select department from employees where city = 'chennai');

select department,salary from employees where department = 'it';

select * from employees 
where salary > all (select salary from employees where department = 'it');

-- each dep avg
select department,avg(salary) from employees group by department;

-- correlated
select * from employees





