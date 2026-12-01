-- Exercise 1.6 | Insert with DEFAULT Values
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

-- Insert with DEFAULT Values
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

select product_id, product_name, category, unit_price, stock_quantity, is_available
from Product
order by product_id;
