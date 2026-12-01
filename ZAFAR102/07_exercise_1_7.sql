-- Exercise 1.7 | Insert and Handle Duplicate Keys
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
insert into Staff (staff_id, first_name, last_name, position, salary, date_of_birth) values
('S002', 'Sarah',    'Johnson',  'Analyst',    32000.00, '1985-03-22'),
('S003', 'Michael',  'Brown',    'Developer',  40000.00, '1990-07-10'),
('S004', 'Emily',    'Davis',    'Analyst',    29000.00, '1992-11-05'),
('S005', 'David',    'Wilson',   'Developer',  42000.00, '1988-01-30'),
('S006', 'Lisa',     'Anderson', 'Supervisor', 36000.00, '1987-09-14');
insert into Staff (staff_id, first_name, last_name, position, salary, date_of_birth)
values ('S007', 'Peter', 'Miller', 'Trainee', null, '1995-04-18');
insert into Staff (last_name, staff_id, first_name, position, salary, date_of_birth)
values ('Thompson', 'S008', 'Jessica', 'Supervisor', 38000.00, '1991-06-20');
create table HighEarners like Staff;
insert into HighEarners
select * from Staff where salary >= 35000;
create table Product (
    product_id    int           not null auto_increment,
    product_name  varchar(100)  not null,
    category      varchar(50)   not null default 'General',
    unit_price    decimal(10,2) not null default 9.99,
    stock_quantity     int           not null default 0,
    is_available  tinyint       not null default 1,
    created_at    timestamp     not null default current_timestamp,
    constraint primary_key_product primary key (product_id)
);
insert into Product (product_name) values ('Notebook');
insert into Product (product_name, category, unit_price)
values ('Wireless Mouse', 'Electronics', 24.50);
insert into Product (product_name, category, unit_price, stock_quantity, is_available)
values ('Desk Lamp', 'Office', 35.00, 12, 0);

-- Insert and Handle Duplicate Keys
insert ignore into Staff (staff_id, first_name, last_name, position, salary, date_of_birth)
values ('S002', 'Duplicate', 'Sarah', 'Analyst', 99999.00, '2000-01-01');
select count(*) as s002_rows_after_ignore_duplicate
from Staff
where staff_id = 'S002';
select salary as s002_salary_after_ignore_duplicate
from Staff
where staff_id = 'S002';

insert into Staff (staff_id, first_name, last_name, position, salary, date_of_birth)
select 'S009', 'Robert', 'Taylor', 'Analyst', 28000.00, '1993-12-02'
where not exists (select 1 from Staff where staff_id = 'S009');
select row_count() as rows_inserted_by_not_exists;

insert into Staff (staff_id, first_name, last_name, position, salary, date_of_birth)
select 'S009', 'Robert', 'Taylor', 'Analyst', 28000.00, '1993-12-02'
where not exists (select 1 from Staff where staff_id = 'S009');
select row_count() as rows_inserted_on_second_attempt;

insert ignore into Staff (staff_id, first_name, last_name, position, salary, date_of_birth)
values ('S011', 'Nancy', 'Clark', 'Trainee', 23000.00, '1996-10-08');

select staff_id, first_name, last_name, position, salary
from Staff
where staff_id in ('S002', 'S009', 'S011') order by staff_id;
