CREATE DATABASE join_practice;
USE join_practice;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    city VARCHAR(50)
);

INSERT INTO Students VALUES
(1, 'Arun', 'Chennai'),
(2, 'Ravi', 'Bangalore'),
(3, 'Priya', 'Chennai'),
(4, 'Kumar', 'Hyderabad'),
(5, 'Divya', 'Mumbai'),
(6, 'Suresh', 'Delhi'),
(7, 'Meena', 'Coimbatore'),
(8, 'Ajay', 'Pune'),
(9, 'Sneha', 'Kochi'),
(10, 'Rahul', 'Chennai');

CREATE TABLE Marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    subject VARCHAR(50),
    marks INT
);

INSERT INTO Marks VALUES
(101, 1, 'SQL', 90),
(102, 2, 'Python', 85),
(103, 3, 'SQL', 95),
(104, 4, 'Java', 75),
(105, 5, 'Python', 88),
(106, 11, 'SQL', 80),
(107, 12, 'Java', 70),
(108, 13, 'Python', 92),
(109, 14, 'SQL', 65),
(110, 15, 'Java', 89);



-- Exercise 1 Display student names with their marks using INNER JOIN.
select * from students s
inner join marks m
on s.student_id = m.student_id;

-- Exercise 2 Display all students, including those without marks using LEFT JOIN.
select * from students s
left join marks m
on s.student_id = m.student_id;

-- Exercise 3 Display all marks, including those without students using RIGHT JOIN.
select * from students s
right join marks m
on s.student_id = m.student_id;

-- Exercise 4 Display all records from both tables using FULL OUTER JOIN (simulate it in MySQL)
SELECT *
FROM students s
LEFT JOIN marks m
ON s.student_id = m.student_id

UNION

SELECT *
FROM students s
RIGHT JOIN marks m
ON s.student_id = m.student_id;


-- find avg using over func
select * from marks;

select *, avg(marks) over (partition by subject) avg_mark from marks order by student_id asc;
