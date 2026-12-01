-- EXERCISE 1.5 - Bulk Insert with INSERT ... SELECT
-- Run the whole tab. Each run rebuilds only this exercise's practice tables.
CREATE DATABASE IF NOT EXISTS sql_practice_7ffa9ac1_05 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sql_practice_7ffa9ac1_05;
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

-- EXERCISE 1.5 - Bulk Insert with INSERT ... SELECT
CREATE TABLE HighEarners LIKE Staff;

INSERT INTO HighEarners
SELECT * FROM Staff WHERE salary >= 35000;

SELECT staff_id, CONCAT(first_name, ' ', last_name) AS full_name,
       position, salary
FROM HighEarners ORDER BY salary DESC;

SELECT COUNT(*) AS high_earner_count FROM HighEarners;
