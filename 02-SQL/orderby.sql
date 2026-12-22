-- 1. Create a database named CollegeDB.
create database CollegeDB;
-- 2. Create a table named Students with the above columns.
create table students(
Student_ID int,
Student_Name varchar(20),
Age int,
Department varchar(10),
City varchar(20),
Marks int
);
-- 3. Insert the following 5 student records into the table.
insert into students values
( 101, 'arun', 21, 'python', 'chennai', 85),
( 102, 'priya', 22, 'java', 'madurai', 90),
( 103, 'kumar', 20, 'python', 'coimbator', 75),
( 104, 'divya', 21, 'sql', 'chennai', 95),
( 105, 'rahul', 23, 'java', 'salem', 80);

-- 1. Display all columns from the Students table.
select * from students;

-- 2. Display only Student_Name and Department.
select student_name, department from students;

-- 3. Display only Student_Name and Marks.
select student_name, marks from students;

-- 4. Display all student records in ascending order of Marks.
select * from students order by marks;

select * from students order by marks desc;

select * from students order by student_name;

select * from students order by student_id desc;