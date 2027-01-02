CREATE DATABASE view_db;

USE view_db;

CREATE TABLE employee (
    empno INT PRIMARY KEY,
    ename VARCHAR(30),
    job VARCHAR(30),
    salary INT
);

INSERT INTO
    employee
VALUES (
        101,
        'Anitha',
        'Developer',
        15000
    ),
    (102, 'Kumar', 'Clerk', 10000),
    (103, 'Riwat', 'Admin', 24000),
    (
        104,
        'Anjur',
        'Manager',
        40000
    ),
    (
        105,
        'Vijay',
        'Team Lead',
        25000
    );

-- Create View
CREATE VIEW employee_view AS
SELECT empno, ename, salary
FROM employee;

-- Display View
SELECT * FROM employee_view;

-- Create Index
CREATE INDEX idx_name ON employee (ename);

-- Display Index
SHOW INDEX FROM employee;

-- Drop Index
DROP INDEX idx_name ON employee;