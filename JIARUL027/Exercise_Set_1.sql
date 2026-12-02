-- DreamHome SQL Exercise Set 1 - Basic INSERT Operations
-- Student: ISLAM MD JIARUL
-- Student ID: 20243120027

-- Follow the read-only preflight in README.md before running this file.
CREATE DATABASE IF NOT EXISTS DreamHome;
USE DreamHome;

-- Define the tables before starting the data transaction because DDL commits implicitly.
-- Department is created first so Staff can declare its foreign key from the start.
CREATE TABLE Department (
    department_id CHAR(4) PRIMARY KEY,
    department_name VARCHAR(60) NOT NULL
) ENGINE = InnoDB;

CREATE TABLE Staff (
    staff_id CHAR(4) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    position VARCHAR(50) NOT NULL,
    salary DECIMAL(10, 2) NULL,
    dob DATE NOT NULL,
    department_id CHAR(4) NULL,
    CONSTRAINT fk_staff_department FOREIGN KEY (department_id)
        REFERENCES Department (department_id)
) ENGINE = InnoDB;

-- HighEarners stores a snapshot of the staff details at Exercise 1.5.
CREATE TABLE HighEarners (
    staff_id CHAR(4) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    position VARCHAR(50) NOT NULL,
    salary DECIMAL(10, 2) NOT NULL,
    dob DATE NOT NULL
) ENGINE = InnoDB;

CREATE TABLE Product (
    product_id CHAR(4) PRIMARY KEY,
    product_name VARCHAR(80) NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT UNSIGNED NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE = InnoDB;

START TRANSACTION;

-- Exercise 1.1: Insert John Smith.
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000.00, '1980-05-15');

SELECT staff_id, first_name, last_name, position, salary, dob
FROM Staff
WHERE staff_id = 'S001';

-- Exercise 1.2: Insert five sample staff members in one statement.
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob)
VALUES
    ('S002', 'Sarah', 'Johnson', 'Analyst', 32000.00, '1995-03-12'),
    ('S003', 'Daniel', 'Brown', 'Developer', 41000.00, '1992-08-03'),
    ('S004', 'Aisha', 'Khan', 'Developer', 35000.00, '1994-01-22'),
    ('S005', 'Emily', 'Davis', 'Analyst', 34000.00, '1996-11-09'),
    ('S006', 'Lucas', 'Wilson', 'Trainee', 24000.00, '2001-09-17');

SELECT ROW_COUNT() AS staff_rows_inserted_1_2;

-- Exercise 1.3: Insert a sample staff member with an unknown salary.
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob)
VALUES ('S007', 'Peter', 'Miller', 'Trainee', NULL, '2000-04-04');

SELECT staff_id, first_name, last_name, salary
FROM Staff
WHERE staff_id = 'S007' AND salary IS NULL;

-- Exercise 1.4: Map values using an explicit, different column order.
INSERT INTO Staff (last_name, staff_id, first_name, position, salary, dob)
VALUES ('Thompson', 'S008', 'Jessica', 'Supervisor', 38000.00, '1991-06-20');

SELECT staff_id, first_name, last_name, position, salary, dob
FROM Staff
WHERE staff_id = 'S008';

-- Exercise 1.5: Copy every current staff member earning at least 35000.
INSERT INTO HighEarners (staff_id, first_name, last_name, position, salary, dob)
SELECT staff_id, first_name, last_name, position, salary, dob
FROM Staff
WHERE salary >= 35000.00;

SELECT staff_id, salary
FROM HighEarners
ORDER BY staff_id;

SELECT COUNT(*) AS omitted_qualifying_staff
FROM Staff AS s
LEFT JOIN HighEarners AS h ON h.staff_id = s.staff_id
WHERE s.salary >= 35000.00 AND h.staff_id IS NULL;

SELECT COUNT(*) AS unexpected_or_mismatched_copies
FROM HighEarners AS h
LEFT JOIN Staff AS s ON s.staff_id = h.staff_id
WHERE s.staff_id IS NULL OR s.salary IS NULL OR s.salary < 35000.00
   OR h.salary <> s.salary OR h.first_name <> s.first_name
   OR h.last_name <> s.last_name OR h.position <> s.position OR h.dob <> s.dob;
SELECT COUNT(*) - COUNT(DISTINCT staff_id) AS duplicate_high_earner_ids
FROM HighEarners;

-- Exercise 1.6: Set optional values explicitly for one product and use defaults for the other.
INSERT INTO Product (product_id, product_name, unit_price, stock_quantity, is_active)
VALUES ('P001', 'Desk Lamp', 24.50, 12, FALSE);

INSERT INTO Product (product_id, product_name, unit_price)
VALUES ('P002', 'Notebook', 3.75);

SELECT product_id, product_name, unit_price, stock_quantity, is_active
FROM Product
ORDER BY product_id;

-- Exercise 1.7: Insert the candidate only when its staff ID is absent.
-- The primary key still rejects a conflicting insert if another session wins a race.
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob)
SELECT candidate.staff_id, 'John', 'Smith', 'Analyst', 30000.00, '1980-05-15'
FROM (SELECT 'S001' AS staff_id) AS candidate
LEFT JOIN Staff AS existing ON existing.staff_id = candidate.staff_id
WHERE existing.staff_id IS NULL;

SELECT ROW_COUNT() AS duplicate_attempt_rows_inserted;

SELECT staff_id, first_name, last_name, position, salary, dob
FROM Staff
WHERE staff_id = 'S001';

-- Exercise 1.8: Insert the parent department before its related staff member.
INSERT INTO Department (department_id, department_name)
VALUES ('D001', 'Operations');

INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob, department_id)
VALUES ('S009', 'Nina', 'Patel', 'Coordinator', 33000.00, '1993-07-14', 'D001');

SELECT s.staff_id, s.first_name, s.last_name, d.department_id, d.department_name
FROM Staff AS s
JOIN Department AS d ON d.department_id = s.department_id
WHERE s.staff_id = 'S009';

-- Exercise 1.9: Accept candidate salaries from 25000 through 60000 inclusive.
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob)
SELECT staff_id, first_name, last_name, position, salary, dob
FROM (
    SELECT 'S010' AS staff_id, 'Maya' AS first_name, 'Chen' AS last_name,
           'Analyst' AS position, 34000.00 AS salary, DATE '1997-02-18' AS dob
    UNION ALL
    SELECT 'S011', 'Noah', 'Clark', 'Analyst', 20000.00, DATE '1998-10-11'
) AS candidates
WHERE salary BETWEEN 25000.00 AND 60000.00;

SELECT ROW_COUNT() AS conditional_rows_inserted;
SELECT staff_id, salary
FROM Staff
WHERE staff_id IN ('S010', 'S011')
ORDER BY staff_id;

COMMIT;

-- Exercise 1.10: Compare 12 individual statements with one 12-row statement.
-- Each phase has one transaction and one commit. Timing includes both.
CREATE TEMPORARY TABLE benchmark_single (
    record_id INT PRIMARY KEY,
    sample_amount DECIMAL(10, 2) NOT NULL
) ENGINE = InnoDB;

CREATE TEMPORARY TABLE benchmark_bulk (
    record_id INT PRIMARY KEY,
    sample_amount DECIMAL(10, 2) NOT NULL
) ENGINE = InnoDB;

SET @benchmark_start = NOW(6);
START TRANSACTION;
INSERT INTO benchmark_single (record_id, sample_amount) VALUES (1, 100.00);
INSERT INTO benchmark_single (record_id, sample_amount) VALUES (2, 200.00);
INSERT INTO benchmark_single (record_id, sample_amount) VALUES (3, 300.00);
INSERT INTO benchmark_single (record_id, sample_amount) VALUES (4, 400.00);
INSERT INTO benchmark_single (record_id, sample_amount) VALUES (5, 500.00);
INSERT INTO benchmark_single (record_id, sample_amount) VALUES (6, 600.00);
INSERT INTO benchmark_single (record_id, sample_amount) VALUES (7, 700.00);
INSERT INTO benchmark_single (record_id, sample_amount) VALUES (8, 800.00);
INSERT INTO benchmark_single (record_id, sample_amount) VALUES (9, 900.00);
INSERT INTO benchmark_single (record_id, sample_amount) VALUES (10, 1000.00);
INSERT INTO benchmark_single (record_id, sample_amount) VALUES (11, 1100.00);
INSERT INTO benchmark_single (record_id, sample_amount) VALUES (12, 1200.00);
COMMIT;
SET @single_us = TIMESTAMPDIFF(MICROSECOND, @benchmark_start, NOW(6));

SET @benchmark_start = NOW(6);
START TRANSACTION;
INSERT INTO benchmark_bulk (record_id, sample_amount)
VALUES
    (1, 100.00),
    (2, 200.00),
    (3, 300.00),
    (4, 400.00),
    (5, 500.00),
    (6, 600.00),
    (7, 700.00),
    (8, 800.00),
    (9, 900.00),
    (10, 1000.00),
    (11, 1100.00),
    (12, 1200.00);
COMMIT;
SET @bulk_us = TIMESTAMPDIFF(MICROSECOND, @benchmark_start, NOW(6));

SELECT @single_us AS individual_insert_microseconds,
       @bulk_us AS bulk_insert_microseconds;

SELECT (SELECT COUNT(*) FROM benchmark_single) AS individual_rows,
       (SELECT COUNT(*) FROM benchmark_bulk) AS bulk_rows;

SELECT COUNT(*) AS missing_or_different_bulk_rows
FROM benchmark_single AS s
LEFT JOIN benchmark_bulk AS b ON b.record_id = s.record_id
WHERE b.record_id IS NULL OR b.sample_amount <> s.sample_amount;

-- Final regression review after both benchmark phases.
SELECT staff_id, first_name, last_name, position, salary, dob, department_id
FROM Staff
ORDER BY staff_id;

SELECT staff_id, salary
FROM HighEarners
ORDER BY staff_id;
