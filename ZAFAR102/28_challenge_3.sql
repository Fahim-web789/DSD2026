-- Challenge 3 | Audit Trail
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
insert ignore into Staff (staff_id, first_name, last_name, position, salary, date_of_birth)
values ('S002', 'Duplicate', 'Sarah', 'Analyst', 99999.00, '2000-01-01');
insert into Staff (staff_id, first_name, last_name, position, salary, date_of_birth)
select 'S009', 'Robert', 'Taylor', 'Analyst', 28000.00, '1993-12-02'
where not exists (select 1 from Staff where staff_id = 'S009');
insert into Staff (staff_id, first_name, last_name, position, salary, date_of_birth)
select 'S009', 'Robert', 'Taylor', 'Analyst', 28000.00, '1993-12-02'
where not exists (select 1 from Staff where staff_id = 'S009');
insert ignore into Staff (staff_id, first_name, last_name, position, salary, date_of_birth)
values ('S011', 'Nancy', 'Clark', 'Trainee', 23000.00, '1996-10-08');
set @previous_safe_updates = @@session.sql_safe_updates;
set session sql_safe_updates = 0;
create table Department (
    department_id    varchar(5)  not null,
    department_name  varchar(50) not null,
    location   varchar(50) null,
    constraint primary_key_department primary key (department_id),
    constraint unique_department_name unique (department_name)
);
insert into Department (department_id, department_name, location) values
('D01', 'Information Technology', 'Floor 3'),
('D02', 'Sales',                  'Floor 1'),
('D03', 'Human Resources',        'Floor 2');
update Staff
set department_id = 'D01' where staff_id in ('S001', 'S002', 'S003', 'S005');
update Staff
set department_id = 'D02' where staff_id in ('S004', 'S008', 'S009');
update Staff
set department_id = 'D03' where staff_id in ('S006', 'S007', 'S011');
alter table Staff
add constraint foreign_key_staff_department
foreign key (department_id) references Department(department_id);
insert into Staff (staff_id, first_name, last_name, position, salary, date_of_birth, department_id)
values ('S012', 'Daniel', 'Lewis', 'Analyst', 22000.00, '1994-03-17', 'D02');
DELIMITER $$
create procedure demonstrate_foreign_key_error()
begin
    declare error_message varchar(255);
    declare exit handler for sqlexception
    begin
        get diagnostics condition 1 error_message = message_text;
        select 'FOREIGN KEY ERROR (expected)' as result, error_message as message;
    end;
    insert into Staff (staff_id, first_name, last_name, position, salary, department_id)
    values ('S099', 'Bad', 'Department', 'Analyst', 30000.00, 'D99');
end$$
DELIMITER ;
set session sql_safe_updates = @previous_safe_updates;
insert into Staff (staff_id, first_name, last_name, position, salary, date_of_birth, department_id)
select 'S010', 'Jennifer', 'Martinez', 'Developer', 39000.00, '1989-08-25', 'D01'
where 39000 between 20000 and 60000
  and not exists (select 1 from Staff where staff_id = 'S010');
insert into Staff (staff_id, first_name, last_name, position, salary, date_of_birth, department_id)
select 'S098', 'Too', 'Expensive', 'Developer', 90000.00, '1990-01-01', 'D01'
where 90000 between 20000 and 60000
  and not exists (select 1 from Staff where staff_id = 'S098');
create table PerformanceTest (
    id    int          not null auto_increment,
    name  varchar(100) not null,
    constraint primary_key_performance_test primary key (id)
);
DELIMITER $$
create procedure insert_rows_individually(in number_of_rows int)
begin
    declare row_number_to_insert int default 1;
    while row_number_to_insert <= number_of_rows do
        insert into PerformanceTest (name) values (concat('Single-', row_number_to_insert));
        set row_number_to_insert = row_number_to_insert + 1;
    end while;
end$$
DELIMITER ;
call insert_rows_individually(500);
truncate table PerformanceTest;
insert into PerformanceTest (name)
with recursive number_sequence as (
    select 1 as sequence_number
    union all
    select sequence_number + 1 from number_sequence where sequence_number < 500
)
select concat('Bulk-', sequence_number) from number_sequence;
create table SalaryAudit (
    audit_id    int           not null auto_increment,
    staff_id    varchar(5)    not null,
    old_salary  decimal(10,2) null,
    new_salary  decimal(10,2) null,
    changed_at  timestamp     not null default current_timestamp,
    changed_by  varchar(100)  not null,
    constraint primary_key_salary_audit primary key (audit_id)
);
DELIMITER $$
create trigger record_salary_change
after update on Staff
for each row
begin
    if not (old.salary <=> new.salary) then
        insert into SalaryAudit (staff_id, old_salary, new_salary, changed_by)
        values (old.staff_id, old.salary, new.salary, current_user());
    end if;
end$$
DELIMITER ;
DELIMITER $$
create trigger check_staffing_before_delete
before delete on Staff
for each row
begin
    declare remaining_managers   int;
    declare remaining_analysts   int;
    declare remaining_developers int;

    select count(*) into remaining_managers
    from Staff
    where position = 'Manager' and staff_id <> old.staff_id;

    select count(*) into remaining_analysts
    from Staff
    where position like '%Analyst%' and staff_id <> old.staff_id;

    select count(*) into remaining_developers
    from Staff
    where position like '%Developer%' and staff_id <> old.staff_id;

    if remaining_managers < 1 then
        signal sqlstate '45000'
        set message_text = 'Delete blocked: at least 1 Manager must remain';
    elseif remaining_analysts < 2 then
        signal sqlstate '45000'
        set message_text = 'Delete blocked: at least 2 Analysts must remain';
    elseif remaining_developers < 2 then
        signal sqlstate '45000'
        set message_text = 'Delete blocked: at least 2 Developers must remain';
    end if;
end$$
DELIMITER ;
set @previous_safe_updates = @@session.sql_safe_updates;
set session sql_safe_updates = 0;
update Staff
set salary = 50000.00 where staff_id = 'S001';
set session sql_safe_updates = @previous_safe_updates;
set @previous_safe_updates = @@session.sql_safe_updates;
set session sql_safe_updates = 0;
update Staff
set position = 'Senior Analyst', salary = 35000.00
where staff_id = 'S002';
set session sql_safe_updates = @previous_safe_updates;
set @previous_safe_updates = @@session.sql_safe_updates;
set session sql_safe_updates = 0;
update Staff
set salary = salary * 1.10
where position like '%Analyst%';
set session sql_safe_updates = @previous_safe_updates;
set @previous_safe_updates = @@session.sql_safe_updates;
set session sql_safe_updates = 0;
update Staff
set salary = salary * case
    when position = 'Manager'              then 1.15
    when position like '%Analyst%'         then 1.10
    when position like '%Developer%'       then 1.08
    else 1.05
end;
set session sql_safe_updates = @previous_safe_updates;
set @previous_safe_updates = @@session.sql_safe_updates;
set session sql_safe_updates = 0;
update Staff
set salary = 25000.00 where salary is null;
set session sql_safe_updates = @previous_safe_updates;
set @previous_safe_updates = @@session.sql_safe_updates;
set session sql_safe_updates = 0;
delete from Staff where staff_id = 'S007';
set session sql_safe_updates = @previous_safe_updates;
set @previous_safe_updates = @@session.sql_safe_updates;
set session sql_safe_updates = 0;
delete from Staff where position = 'Trainee';
set session sql_safe_updates = @previous_safe_updates;
set @previous_safe_updates = @@session.sql_safe_updates;
set session sql_safe_updates = 0;
delete from Staff
where position like '%Analyst%' and salary < 30000;
set session sql_safe_updates = @previous_safe_updates;
set @previous_safe_updates = @@session.sql_safe_updates;
set session sql_safe_updates = 0;
update Staff
set is_active = 0 where position like '%Developer%';
set session sql_safe_updates = @previous_safe_updates;
set @previous_safe_updates = @@session.sql_safe_updates;
set session sql_safe_updates = 0;
start transaction;
update Staff
set salary = salary - 5000 where staff_id = 'S001' and salary >= 5000;
update Staff
set salary = salary + 5000 where staff_id = 'S002';
commit;
set session sql_safe_updates = @previous_safe_updates;
set @previous_safe_updates = @@session.sql_safe_updates;
set session sql_safe_updates = 0;
start transaction;
update Staff
set salary = salary + 1000 where staff_id = 'S001';
rollback;
set session sql_safe_updates = @previous_safe_updates;
DELIMITER $$
create procedure insert_staff_batch()
begin
    declare error_message varchar(255);
    declare exit handler for sqlexception
    begin
        get diagnostics condition 1 error_message = message_text;
        rollback;
        select 'ERROR - transaction rolled back' as status,
               error_message as error_message;
    end;

    start transaction;

    insert into Staff (staff_id, first_name, last_name, position, salary, date_of_birth, department_id)
    values ('S020', 'Test', 'Rollback', 'Analyst', 30000.00, '1999-01-01', 'D02');

    insert into Staff (staff_id, first_name, last_name, position, salary, date_of_birth, department_id)
    values ('S001', 'Duplicate', 'Key', 'Manager', 99999.00, '1999-01-01', 'D01');

    commit;
    select 'SUCCESS - transaction committed' as status,
           'Both rows inserted' as error_message;
end$$
DELIMITER ;
set @previous_safe_updates = @@session.sql_safe_updates;
set session sql_safe_updates = 0;
update Staff
set position = 'Senior Developer',
    salary   = salary * 1.25,
    is_active = 1
where staff_id = 'S002';
set session sql_safe_updates = @previous_safe_updates;
insert into Department (department_id, department_name, location)
values ('D04', 'Support', 'Floor 1');
insert into Staff (staff_id, first_name, last_name, position, salary, date_of_birth, department_id) values
('S013', 'Amanda', 'King',  'Developer',  41000.00, '1990-02-14', 'D04'),
('S014', 'Chris',  'Evans', 'Analyst',    30000.00, '1991-05-09', 'D04'),
('S015', 'Tom',    'Harris','Trainee',    21000.00, '1998-12-01', 'D04');
set @previous_safe_updates = @@session.sql_safe_updates;
set session sql_safe_updates = 0;
update Staff
set salary = salary * case
    when position = 'Manager'          then 1.10
    when position = 'Senior Developer' then 1.08
    when position = 'Developer'        then 1.08
    when position = 'Senior Analyst'   then 1.06
    when position = 'Analyst'          then 1.06
    when position = 'Supervisor'       then 1.05
    when position = 'Trainee'          then 1.00
    else 1.03
end;
delete from Staff where position = 'Trainee';
set session sql_safe_updates = @previous_safe_updates;
insert into Staff (staff_id, first_name, last_name, position, salary, date_of_birth, department_id) values
('S016', 'Oliver', 'Grant', 'Developer', 30000.00, '1993-06-11', 'D01'),
('S017', 'Sophia', 'Reed',  'Developer', 30000.00, '1994-09-23', 'D01');
DELIMITER $$
create procedure test_staffing_limits(in role_pattern varchar(30))
begin
    declare done int default 0;
    declare selected_staff_id varchar(5);
    declare error_message varchar(255);
    declare staff_cursor cursor for
        select staff_id from Staff where position like role_pattern order by staff_id;
    declare continue handler for not found set done = 1;
    declare exit handler for sqlexception
    begin
        get diagnostics condition 1 error_message = message_text;
        rollback;
        select role_pattern as role_tested, 'BLOCKED - all changes rolled back' as result,
               error_message as reason;
    end;

    start transaction;
    open staff_cursor;
    read_loop: loop
        fetch staff_cursor into selected_staff_id;
        if done then
            leave read_loop;
        end if;
        delete from Staff where staff_id = selected_staff_id;
    end loop;
    close staff_cursor;
    commit;

    select role_pattern as role_tested, 'ALL DELETED' as result,
           'No minimum was violated' as reason;
end$$
DELIMITER ;

-- Audit Trail
select count(*) as total_salary_changes_logged from SalaryAudit;

select audit_id, staff_id, old_salary, new_salary,
       round(new_salary - old_salary, 2) as difference,
       changed_at, changed_by
from SalaryAudit
order by audit_id desc
limit 15;

select staff_id,
       count(*) as number_of_changes,
       min(new_salary - old_salary) as smallest_change,
       max(new_salary - old_salary) as largest_change
from SalaryAudit
group by staff_id
order by staff_id;

select staff_member.staff_id,
       concat(staff_member.first_name, ' ', staff_member.last_name) as full_name,
       staff_member.position, staff_member.salary, staff_member.is_active,
       staff_department.department_name
from Staff staff_member
left join Department staff_department on staff_department.department_id = staff_member.department_id
order by staff_member.staff_id;

select position, count(*) as staff_count,
       min(salary) as minimum_salary,
       max(salary) as maximum_salary,
       round(avg(salary), 2) as average_salary
from Staff
group by position
order by position;

select 'Staff' as table_name, count(*) as row_count from Staff
union all select 'Department', count(*) from Department
union all select 'HighEarners', count(*) from HighEarners
union all select 'Product', count(*) from Product
union all select 'SalaryAudit', count(*) from SalaryAudit
union all select 'PerformanceTest', count(*) from PerformanceTest;
