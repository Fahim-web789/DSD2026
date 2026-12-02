-- Exercise Set 1: Basic INSERT Operations
-- Database: DreamHome

DROP DATABASE IF EXISTS DreamHome;
CREATE DATABASE DreamHome;
USE DreamHome;

-- Exercise 1.1: Insert a single record
CREATE TABLE Staff (
    staff_id   VARCHAR(10) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name  VARCHAR(50) NOT NULL,
    position   VARCHAR(50) NOT NULL,
    salary     DECIMAL(10,2) NULL,
    dob        DATE
);

INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15');

-- Exercise 1.2: Insert multiple records
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob)
VALUES
 ('S002', 'Sarah',   'Johnson',  'Analyst',   32000, '1990-03-12'),
 ('S003', 'Michael', 'Brown',    'Developer', 42000, '1988-11-02'),
 ('S004', 'Emily',   'Davis',    'Developer', 40000, '1992-07-25'),
 ('S005', 'David',   'Wilson',   'Trainee',   22000, '2000-01-30'),
 ('S006', 'Lisa',    'Anderson', 'Analyst',   28000, '1993-09-18');

-- Exercise 1.3: Insert with NULL values
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob)
VALUES ('S007', 'Peter', 'Miller', 'Trainee', NULL, '1999-12-05');

-- Exercise 1.4: Different column order
INSERT INTO Staff (last_name, staff_id, first_name, position, salary, dob)
VALUES ('Thompson', 'S008', 'Jessica', 'Supervisor', 38000, '1991-06-20');

-- Exercise 1.5: Bulk insert with INSERT ... SELECT
CREATE TABLE HighEarners (
    staff_id   VARCHAR(10) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name  VARCHAR(50) NOT NULL,
    position   VARCHAR(50) NOT NULL,
    salary     DECIMAL(10,2),
    dob        DATE
);

INSERT INTO HighEarners (staff_id, first_name, last_name, position, salary, dob)
SELECT staff_id, first_name, last_name, position, salary, dob
FROM Staff
WHERE salary >= 35000;

-- Exercise 1.6: DEFAULT values
CREATE TABLE Product (
    product_id   INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category     VARCHAR(50)   DEFAULT 'General',
    price        DECIMAL(10,2) DEFAULT 0.00,
    quantity     INT           DEFAULT 0
);

INSERT INTO Product (product_name) VALUES ('Mystery Item');
INSERT INTO Product (product_name, price) VALUES ('Notebook', 3.50);
INSERT INTO Product (product_name, category, price, quantity)
VALUES ('Laptop', 'Electronics', 899.99, 10);

-- Exercise 1.7: Prevent duplicates (S001 already exists)
INSERT IGNORE INTO Staff (staff_id, first_name, last_name, position, salary, dob)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15');

INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15')
ON DUPLICATE KEY UPDATE salary = VALUES(salary);

INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob)
SELECT 'S009', 'Omar', 'Hassan', 'Developer', 36000, '1994-04-04'
WHERE NOT EXISTS (SELECT 1 FROM Staff WHERE staff_id = 'S009');

-- Exercise 1.8: Multi-table insert (related records)
CREATE TABLE Department (
    dept_id   INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL UNIQUE,
    location  VARCHAR(50)
);

ALTER TABLE Staff
    ADD COLUMN dept_id INT NULL,
    ADD CONSTRAINT fk_staff_dept
        FOREIGN KEY (dept_id) REFERENCES Department(dept_id);

INSERT INTO Department (dept_id, dept_name, location)
VALUES (1, 'Sales',   'Beijing'),
       (2, 'IT',      'Shanghai'),
       (3, 'Support', 'Guangzhou');

INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob, dept_id)
VALUES ('S010', 'Anna', 'Lee', 'Analyst', 34000, '1995-08-14', 1);

-- This would fail (error 1452) because department 99 does not exist:
-- INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob, dept_id)
-- VALUES ('S011', 'Tom', 'Grey', 'Developer', 37000, '1993-02-02', 99);

SELECT s.staff_id, s.first_name, s.last_name, d.dept_name
FROM Staff s JOIN Department d ON s.dept_id = d.dept_id;

-- Exercise 1.9: Conditional insert (salary must be 20000 to 60000)
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob)
SELECT 'S012', 'Noor', 'Ali', 'Developer', 41000, '1996-10-10'
WHERE 41000 BETWEEN 20000 AND 60000;

INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob)
SELECT 'S013', 'Rich', 'Person', 'Developer', 90000, '1990-01-01'
WHERE 90000 BETWEEN 20000 AND 60000;

SELECT staff_id, first_name, salary FROM Staff WHERE staff_id IN ('S012', 'S013');

-- Exercise 1.10: Single vs bulk insert
CREATE TABLE PerfTest (
    id  INT AUTO_INCREMENT PRIMARY KEY,
    val VARCHAR(50)
);

-- Approach A: 10 separate single-row INSERT statements
SET @t0 = NOW(6);
INSERT INTO PerfTest (val) VALUES ('row 1');
INSERT INTO PerfTest (val) VALUES ('row 2');
INSERT INTO PerfTest (val) VALUES ('row 3');
INSERT INTO PerfTest (val) VALUES ('row 4');
INSERT INTO PerfTest (val) VALUES ('row 5');
INSERT INTO PerfTest (val) VALUES ('row 6');
INSERT INTO PerfTest (val) VALUES ('row 7');
INSERT INTO PerfTest (val) VALUES ('row 8');
INSERT INTO PerfTest (val) VALUES ('row 9');
INSERT INTO PerfTest (val) VALUES ('row 10');
SET @t1 = NOW(6);
SELECT TIMESTAMPDIFF(MICROSECOND, @t0, @t1) / 1000 AS single_inserts_ms;

TRUNCATE TABLE PerfTest;

-- Approach B: ONE statement inserting the same 10 rows
SET @t2 = NOW(6);
INSERT INTO PerfTest (val)
VALUES ('row 1'),('row 2'),('row 3'),('row 4'),('row 5'),
       ('row 6'),('row 7'),('row 8'),('row 9'),('row 10');
SET @t3 = NOW(6);
SELECT TIMESTAMPDIFF(MICROSECOND, @t2, @t3) / 1000 AS bulk_insert_ms;

-- Bonus: bulk insert of 1000 rows in one statement
TRUNCATE TABLE PerfTest;
SET SESSION cte_max_recursion_depth = 2000;
SET @t4 = NOW(6);
INSERT INTO PerfTest (val)
WITH RECURSIVE seq (n) AS (
    SELECT 1 UNION ALL SELECT n + 1 FROM seq WHERE n < 1000
)
SELECT CONCAT('row ', n) FROM seq;
SET @t5 = NOW(6);
SELECT TIMESTAMPDIFF(MICROSECOND, @t4, @t5) / 1000 AS bulk_1000_rows_ms;

SELECT COUNT(*) AS total_rows FROM PerfTest;

-- Result: single inserts ~721 ms vs bulk insert ~122 ms for the same 10 rows.