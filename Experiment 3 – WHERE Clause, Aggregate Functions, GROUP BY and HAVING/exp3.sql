create database college;

use college;

create table student (
    id int primary key,
    name VARCHAR(30) not null,
    dept VARCHAR(20) not null,
    marks int not null
);

INSERT INTO
    student
VALUES (1, 'Arun', 'AIML', 90),
    (2, 'Bala', 'CSE', 80),
    (3, 'Kumar', 'AIML', 85),
    (4, 'Ravi', 'CSE', 70);

SELECT * FROM student;

SELECT * from student where dept = 'AIML';

select * from student where dept = 'AIML' and marks > 80;

SELECT count(*) from student;

select avg(marks) from student;

SELECT max(marks) from student;

SELECT min(marks) from student;

select sum(marks) from student;

select dept, avg(marks) from student GROUP BY dept;

select dept, avg(marks)
from student
GROUP BY
    dept
HAVING
    avg(marks) > 80;