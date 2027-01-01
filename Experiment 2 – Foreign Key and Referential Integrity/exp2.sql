create database shop;

use shop;

create table person (
    id int primary key,
    name varchar(20) not null,
    age int not null
);

CREATE table orders (
    orderid int PRIMARY key,
    ordername VARCHAR(30),
    id int,
    Foreign Key (id) REFERENCES person (id)
);

insert into person
values (1, 'gowtham', 21),
    (2, 'hari', 22),
    (3, 'ashwin', 28);

insert into orders values (1, 'mobile', 1), (2, 'laptop', 2), (3, 'chair', 3);

SELECT * from person;

SELECT * FROM orders;