CREATE DATABASE join_db;

USE join_db;

CREATE TABLE dept (
    dno INT,
    dname VARCHAR(30),
    loc VARCHAR(30)
);

CREATE TABLE emp (
    eno INT,
    ename VARCHAR(30),
    job VARCHAR(30),
    dno INT
);

INSERT INTO
    dept
VALUES (10, 'Inventory', 'Hyd'),
    (20, 'Finance', 'Bangalore'),
    (30, 'HR', 'Mumbai');

INSERT INTO
    emp
VALUES (111, 'Saketh', 'Analyst', 10),
    (222, 'Sandeep', 'Clerk', 20),
    (333, 'Jagan', 'Manager', 10),
    (444, 'Madhu', 'Engineer', 40);

-- Natural Join
SELECT * from emp NATURAL JOIN dept;

-- Equi Join
SELECT eno, ename, job, dname, loc
from emp
    join dept on dept.dno = emp.dno;

-- Left Outer Join
SELECT eno, ename, job, dname, loc
from emp
    left join dept on dept.dno = emp.dno;

-- Right Outer Join
SELECT eno, ename, job, dname, loc
from emp
    right join dept on dept.dno = emp.dno;

-- Full Outer Join in MySQL
SELECT eno, ename, job, dname
from emp
    left join dept on dept.dno = emp.dno

UNION
SELECT eno, ename, job, dname
from emp
    right join dept on dept.dno = emp.dno;