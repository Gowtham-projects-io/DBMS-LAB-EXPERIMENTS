CREATE DATABASE trigger_db;

USE trigger_db;

CREATE TABLE account (
    acct_num INT PRIMARY KEY,
    amount INT
);

INSERT INTO account VALUES (1, 150);

DELIMITER //

CREATE TRIGGER before_insert_account
BEFORE INSERT ON account
FOR EACH ROW
BEGIN
    IF NEW.amount < 0 THEN
        SET NEW.amount = 0;
    ELSEIF NEW.amount > 100 THEN
        SET NEW.amount = 100;
    END IF;
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER before_update_account
BEFORE UPDATE ON account
FOR EACH ROW
BEGIN
    IF NEW.amount < 0 THEN
        SET NEW.amount = 0;
    ELSEIF NEW.amount > 100 THEN
        SET NEW.amount = 100;
    END IF;
END //

DELIMITER ;

CREATE TABLE account_log (acct_num INT, old_amount INT);

DELIMITER //

CREATE TRIGGER before_delete_account
BEFORE DELETE ON account
FOR EACH ROW
BEGIN
    INSERT INTO account_log VALUES (OLD.acct_num, OLD.amount);
END //

DELIMITER ;

INSERT into account values (2, -100);

UPDATE account set amount = 2000 where acct_num = 1;

DELETE from account WHERE acct_num = 2;

SELECT * from account_log;