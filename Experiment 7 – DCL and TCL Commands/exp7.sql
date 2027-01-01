CREATE DATABASE transaction_db;

USE transaction_db;

CREATE TABLE student (id INT, name VARCHAR(30));

create user 'user'@'localhost' IDENTIFIED by 'user123';

grant select, insert on transaction_db.student to 'user'@'localhost';

revoke insert on transaction_db.student from 'user'@'localhost';

start transaction;

INSERT into student values (3, 'rumar');

savepoint s1;

INSERT into student values (4, 'ravi');

ROLLBACK to s1;

commit;

SELECT * from student;