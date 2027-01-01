-- SQLite-compatible version of exp8.sql
-- SQLite does not support MySQL's DELIMITER or IF ... THEN SET NEW.col = ...
-- Use AFTER INSERT / AFTER UPDATE triggers with WHEN guards instead.

CREATE TABLE account (
    acct_num INT PRIMARY KEY,
    amount INT
);

INSERT INTO account VALUES (1, 150);

CREATE TRIGGER after_insert_account_low
AFTER INSERT ON account
WHEN NEW.amount < 0
BEGIN
    UPDATE account SET amount = 0 WHERE acct_num = NEW.acct_num;
END;

CREATE TRIGGER after_insert_account_high
AFTER INSERT ON account
WHEN NEW.amount > 100
BEGIN
    UPDATE account SET amount = 100 WHERE acct_num = NEW.acct_num;
END;

CREATE TRIGGER after_update_account_low
AFTER UPDATE OF amount ON account
WHEN NEW.amount < 0
BEGIN
    UPDATE account SET amount = 0 WHERE acct_num = NEW.acct_num;
END;

CREATE TRIGGER after_update_account_high
AFTER UPDATE OF amount ON account
WHEN NEW.amount > 100
BEGIN
    UPDATE account SET amount = 100 WHERE acct_num = NEW.acct_num;
END;

CREATE TABLE account_log (acct_num INT, old_amount INT);

CREATE TRIGGER before_delete_account
BEFORE DELETE ON account
BEGIN
    INSERT INTO account_log VALUES (OLD.acct_num, OLD.amount);
END;

INSERT INTO account VALUES (2, -100);

UPDATE account SET amount = 2000 WHERE acct_num = 1;

DELETE FROM account WHERE acct_num = 2;

SELECT * FROM account;
SELECT * FROM account_log;
