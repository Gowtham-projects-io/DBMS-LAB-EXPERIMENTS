create database company;

use company;

create table employer (
    empno int primary key,
    empname varchar(30) not null,
    empid int unique not null,
    job_role varchar(30) not null,
    salary int not null check (salary > 10000)
);

insert into
    employer
values (
        1,
        'Arun',
        101,
        'ML Engineer',
        50000
    ),
    (
        2,
        'Ravi',
        102,
        'Data Scientist',
        60000
    ),
    (
        3,
        'Sita',
        103,
        'Software Engineer',
        70000
    );

select * from employer;

update employer set salary = 100000 where empno = 1;

ALTER TABLE employer add experience int;

select * from employer;

delete from employer where empno = 2;

SELECT * from employer;