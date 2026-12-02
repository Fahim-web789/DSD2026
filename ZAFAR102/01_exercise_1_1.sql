-- Exercise 1.1 | Insert a Single Record
create database if not exists DreamHome character set utf8mb4 collate utf8mb4_unicode_ci;
use DreamHome;
drop procedure if exists test_staffing_limits;
drop procedure if exists insert_staff_batch;
drop procedure if exists insert_rows_individually;
drop procedure if exists demonstrate_foreign_key_error;
drop table if exists Staff;
drop table if exists HighEarners;
drop table if exists Department;
drop table if exists Product;
drop table if exists SalaryAudit;
drop table if exists PerformanceTest;

-- Insert a Single Record
create table Staff (
    staff_id       varchar(5)    not null,
    first_name     varchar(50)   not null,
    last_name      varchar(50)   not null,
    position       varchar(30)   not null,
    salary         decimal(10,2) null,
    date_of_birth            date          null,
    department_id  varchar(5)    null,
    is_active      tinyint       not null default 1,
    created_at     timestamp     not null default current_timestamp,
    constraint primary_key_staff primary key (staff_id)
);

insert into Staff (staff_id, first_name, last_name, position, salary, date_of_birth)
values ('S001', 'John', 'Smith', 'Manager', 45000.00, '1980-05-15');

select staff_id, first_name, last_name, position, salary, date_of_birth
from Staff
where staff_id = 'S001';
