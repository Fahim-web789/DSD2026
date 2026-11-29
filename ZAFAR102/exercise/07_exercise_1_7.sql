-- EXERCISE 1.7 - Insert and Handle Duplicate Keys
-- Run the whole tab. Each run rebuilds only this exercise's practice tables.
CREATE DATABASE IF NOT EXISTS sql_practice_7ffa9ac1_07 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sql_practice_7ffa9ac1_07;
DROP PROCEDURE IF EXISTS sp_test_balance;
DROP PROCEDURE IF EXISTS sp_batch_insert_with_rollback;
DROP PROCEDURE IF EXISTS sp_single_inserts;
DROP PROCEDURE IF EXISTS sp_demo_fk_error;
DROP TABLE IF EXISTS Staff;
DROP TABLE IF EXISTS HighEarners;
DROP TABLE IF EXISTS Department;
DROP TABLE IF EXISTS Product;
DROP TABLE IF EXISTS SalaryAudit;
DROP TABLE IF EXISTS PerformanceTest;

-- Rebuild the data used by this exercise.
CREATE TABLE Staff (
    staff_id       VARCHAR(5)    NOT NULL,
    first_name     VARCHAR(50)   NOT NULL,
    last_name      VARCHAR(50)   NOT NULL,
    position       VARCHAR(30)   NOT NULL,
    salary         DECIMAL(10,2) NULL,
    dob            DATE          NULL,
    department_id  VARCHAR(5)    NULL,
    is_active      TINYINT       NOT NULL DEFAULT 1,
    created_at     TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_staff PRIMARY KEY (staff_id)
);
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000.00, '1980-05-15');
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob) VALUES
('S002', 'Sarah',    'Johnson',  'Analyst',    32000.00, '1985-03-22'),
('S003', 'Michael',  'Brown',    'Developer',  40000.00, '1990-07-10'),
('S004', 'Emily',    'Davis',    'Analyst',    29000.00, '1992-11-05'),
('S005', 'David',    'Wilson',   'Developer',  42000.00, '1988-01-30'),
('S006', 'Lisa',     'Anderson', 'Supervisor', 36000.00, '1987-09-14');
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob)
VALUES ('S007', 'Peter', 'Miller', 'Trainee', NULL, '1995-04-18');
INSERT INTO Staff (last_name, staff_id, first_name, position, salary, dob)
VALUES ('Thompson', 'S008', 'Jessica', 'Supervisor', 38000.00, '1991-06-20');
CREATE TABLE HighEarners LIKE Staff;
INSERT INTO HighEarners
SELECT * FROM Staff WHERE salary >= 35000;
CREATE TABLE Product (
    product_id    INT           NOT NULL AUTO_INCREMENT,
    product_name  VARCHAR(100)  NOT NULL,
    category      VARCHAR(50)   NOT NULL DEFAULT 'General',
    unit_price    DECIMAL(10,2) NOT NULL DEFAULT 9.99,
    stock_qty     INT           NOT NULL DEFAULT 0,
    is_available  TINYINT       NOT NULL DEFAULT 1,
    created_at    TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_product PRIMARY KEY (product_id)
);
INSERT INTO Product (product_name) VALUES ('Notebook');
INSERT INTO Product (product_name, category, unit_price)
VALUES ('Wireless Mouse', 'Electronics', 24.50);
INSERT INTO Product (product_name, category, unit_price, stock_qty, is_available)
VALUES ('Desk Lamp', 'Office', 35.00, 12, 0);

-- EXERCISE 1.7 - Insert and Handle Duplicate Keys
INSERT IGNORE INTO Staff (staff_id, first_name, last_name, position, salary, dob)
VALUES ('S002', 'Duplicate', 'Sarah', 'Analyst', 99999.00, '2000-01-01');
SELECT COUNT(*) AS s002_rows_after_ignore_duplicate
FROM Staff WHERE staff_id = 'S002';
SELECT salary AS s002_salary_after_ignore_duplicate
FROM Staff WHERE staff_id = 'S002';

INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob)
SELECT 'S009', 'Robert', 'Taylor', 'Analyst', 28000.00, '1993-12-02'
WHERE NOT EXISTS (SELECT 1 FROM Staff WHERE staff_id = 'S009');
SELECT ROW_COUNT() AS rows_inserted_by_not_exists;

INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob)
SELECT 'S009', 'Robert', 'Taylor', 'Analyst', 28000.00, '1993-12-02'
WHERE NOT EXISTS (SELECT 1 FROM Staff WHERE staff_id = 'S009');
SELECT ROW_COUNT() AS rows_inserted_on_second_attempt;

INSERT IGNORE INTO Staff (staff_id, first_name, last_name, position, salary, dob)
VALUES ('S011', 'Nancy', 'Clark', 'Trainee', 23000.00, '1996-10-08');

SELECT staff_id, first_name, last_name, position, salary
FROM Staff WHERE staff_id IN ('S002', 'S009', 'S011') ORDER BY staff_id;
