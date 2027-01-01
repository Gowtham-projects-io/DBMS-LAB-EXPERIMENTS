CREATE DATABASE function_db;

USE function_db;

-- User-defined function
DELIMITER //

CREATE FUNCTION add_num(a INT, b INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN a + b;
END //

DELIMITER ;

-- Calling function
SELECT add_num(10, 10);

-- Stored procedure
DELIMITER //

CREATE PROCEDURE display_student()
BEGIN
    SELECT * FROM student;
END //

DELIMITER ;

CREATE TABLE student (id INT, name VARCHAR(30));

INSERT INTO student VALUES (1, 'Arun'), (2, 'Bala');

CALL display_student();