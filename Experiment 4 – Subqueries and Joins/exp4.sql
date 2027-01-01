CREATE DATABASE studentdb;

USE studentdb;

CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(30)
);

CREATE TABLE student (
    id INT PRIMARY KEY,
    name VARCHAR(30),
    marks INT,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES department (dept_id)
);

INSERT INTO department VALUES (1, 'AIML'), (2, 'CSE');

INSERT INTO
    student
VALUES (101, 'Arun', 90, 1),
    (102, 'Bala', 80, 2),
    (103, 'Kumar', 85, 1);

-- subquery
SELECT *
from student
where
    marks > (
        SELECT avg(marks)
        from student
    );

-- join operation

SELECT department.dept_name, student.name
from student
    inner join department on department.dept_id = student.dept_id;

SELECT department.dept_name, student.name
from student
    left join department on department.dept_id = student.dept_id;