-- Exercise Set 1: Basic INSERT Operations (DreamHome)

-- Setup: create the DreamHome database (run once)
DROP DATABASE IF EXISTS DreamHome;
CREATE DATABASE DreamHome;
USE DreamHome;
SHOW DATABASES;

-- Exercise 1.1: Insert a Single Record
USE DreamHome;

CREATE TABLE Staff (
    staffNo   VARCHAR(5)    PRIMARY KEY,
    fName     VARCHAR(30)   NOT NULL,
    lName     VARCHAR(30)   NOT NULL,
    position  VARCHAR(30)   NOT NULL,
    salary    DECIMAL(10,2) NULL,
    DOB       DATE
);

INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15');

SELECT * FROM Staff;

-- Exercise 1.2: Insert Multiple Records (5 staff in ONE statement)
USE DreamHome;

INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB) VALUES
    ('S002', 'Sarah',   'Johnson',  'Analyst',   32000, '1988-03-22'),
    ('S003', 'Michael', 'Brown',    'Developer', 40000, '1985-11-08'),
    ('S004', 'Emily',   'Davis',    'Analyst',   28000, '1993-07-14'),
    ('S005', 'David',   'Wilson',   'Trainee',   18000, '1999-01-30'),
    ('S006', 'Lisa',    'Anderson', 'Developer', 37000, '1990-09-05');

SELECT * FROM Staff;

-- Exercise 1.3: Insert with NULL Values (no salary)
USE DreamHome;

INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB)
VALUES ('S007', 'Peter', 'Miller', 'Assistant', NULL, '1995-04-12');

-- Leaving the column out also stores NULL:
-- INSERT INTO Staff (staffNo, fName, lName, position, DOB) VALUES (...);

SELECT * FROM Staff WHERE salary IS NULL;

-- Exercise 1.4: Insert with Different Column Order
USE DreamHome;

-- Columns listed in a different order than the table definition;
-- values just have to match the column list.
INSERT INTO Staff (lName, staffNo, fName, position, salary, DOB)
VALUES ('Thompson', 'S008', 'Jessica', 'Supervisor', 38000, '1991-06-20');

SELECT * FROM Staff WHERE staffNo = 'S008';

-- Exercise 1.5: Bulk Insert with INSERT ... SELECT
USE DreamHome;

CREATE TABLE HighEarners (
    staffNo   VARCHAR(5)    PRIMARY KEY,
    fName     VARCHAR(30),
    lName     VARCHAR(30),
    position  VARCHAR(30),
    salary    DECIMAL(10,2)
);

INSERT INTO HighEarners (staffNo, fName, lName, position, salary)
SELECT staffNo, fName, lName, position, salary
FROM Staff
WHERE salary >= 35000;

SELECT * FROM HighEarners;

-- Exercise 1.6: Insert with DEFAULT Values
USE DreamHome;

CREATE TABLE Product (
    productId  INT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(50)   NOT NULL,
    price      DECIMAL(10,2) DEFAULT 0.00,
    stock      INT           DEFAULT 0,
    category   VARCHAR(30)   DEFAULT 'General',
    createdAt  DATETIME      DEFAULT CURRENT_TIMESTAMP
);

-- All columns given
INSERT INTO Product (name, price, stock, category)
VALUES ('Laptop', 850.00, 10, 'Electronics');

-- Optional columns left out -> defaults are used
INSERT INTO Product (name) VALUES ('Notebook');

-- DEFAULT keyword used explicitly
INSERT INTO Product (name, price, stock, category)
VALUES ('Pen', 1.50, DEFAULT, DEFAULT);

SELECT * FROM Product;

-- Exercise 1.7: Handle Duplicate Keys Safely
USE DreamHome;

-- A plain INSERT of an existing key would fail:
-- INSERT INTO Staff VALUES ('S001','John','Smith','Manager',45000,'1980-05-15');
-- Error 1062: Duplicate entry 'S001' for key 'PRIMARY'

-- Method 1: INSERT IGNORE - skips the duplicate (0 rows affected)
INSERT IGNORE INTO Staff (staffNo, fName, lName, position, salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15');

-- Method 2: ON DUPLICATE KEY UPDATE - updates the existing row instead
INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB)
VALUES ('S002', 'Sarah', 'Johnson', 'Analyst', 33000, '1988-03-22')
ON DUPLICATE KEY UPDATE salary = VALUES(salary);

-- Method 3: INSERT ... SELECT with NOT EXISTS - insert only if missing
INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB)
SELECT 'S009', 'Robert', 'Taylor', 'Developer', 36000, '1987-12-01'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM Staff WHERE staffNo = 'S009');

-- Running Method 3 again inserts nothing (0 rows affected)
INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB)
SELECT 'S009', 'Robert', 'Taylor', 'Developer', 36000, '1987-12-01'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM Staff WHERE staffNo = 'S009');

SELECT * FROM Staff;

-- Exercise 1.8: Multi-Table Insert (Related Records)
USE DreamHome;

CREATE TABLE Department (
    deptNo    VARCHAR(4)  PRIMARY KEY,
    deptName  VARCHAR(30) NOT NULL,
    location  VARCHAR(30)
);

-- Link Staff to Department with a foreign key
ALTER TABLE Staff ADD COLUMN deptNo VARCHAR(4) NULL;
ALTER TABLE Staff
    ADD CONSTRAINT fk_staff_dept FOREIGN KEY (deptNo) REFERENCES Department(deptNo);

-- 1) Parent rows first
INSERT INTO Department (deptNo, deptName, location) VALUES
    ('D01', 'Management', 'London'),
    ('D02', 'IT',         'Glasgow'),
    ('D03', 'Support',    'Aberdeen');

-- 2) Then child rows that reference them
INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB, deptNo)
VALUES ('S010', 'Anna', 'Clark', 'Developer', 39000, '1992-02-18', 'D02');

-- Referential integrity: a department that does not exist is rejected
-- INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB, deptNo)
-- VALUES ('S011', 'Tom', 'Lee', 'Analyst', 30000, '1994-08-08', 'D99');
-- Error 1452: Cannot add or update a child row: a foreign key constraint fails

SELECT s.staffNo, s.fName, s.lName, s.position, d.deptName, d.location
FROM Staff s JOIN Department d ON s.deptNo = d.deptNo;

-- Exercise 1.9: Conditional Insert Based on Business Logic
-- Rule: only insert if salary is between 20000 and 50000
--       and the staff number is not already used.
USE DreamHome;

-- Meets the rule -> inserted (1 row affected)
INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB, deptNo)
SELECT 'S011', 'Tom', 'Lee', 'Analyst', 30000, '1994-08-08', 'D03'
FROM DUAL
WHERE 30000 BETWEEN 20000 AND 50000
  AND NOT EXISTS (SELECT 1 FROM Staff WHERE staffNo = 'S011');

-- Breaks the rule (salary too high) -> not inserted (0 rows affected)
INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB, deptNo)
SELECT 'S012', 'Mark', 'Green', 'Manager', 90000, '1979-10-10', 'D01'
FROM DUAL
WHERE 90000 BETWEEN 20000 AND 50000
  AND NOT EXISTS (SELECT 1 FROM Staff WHERE staffNo = 'S012');

SELECT * FROM Staff WHERE staffNo IN ('S011', 'S012');

-- Exercise 1.10: Performance Comparison - Single vs Bulk Insert
-- Compare the Duration column in the Output panel.
USE DreamHome;

DROP TABLE IF EXISTS PerfTest;
CREATE TABLE PerfTest (
    id    INT PRIMARY KEY,
    label VARCHAR(20)
);

-- A) 2000 single-row INSERT statements (one per loop iteration)
DROP PROCEDURE IF EXISTS single_inserts;
DELIMITER $$
CREATE PROCEDURE single_inserts()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 2000 DO
        INSERT INTO PerfTest (id, label) VALUES (i, CONCAT('row ', i));
        SET i = i + 1;
    END WHILE;
END$$
DELIMITER ;

CALL single_inserts();                         -- <- note its Duration

SELECT COUNT(*) AS rows_after_single FROM PerfTest;

-- B) ONE bulk INSERT statement for the same 2000 rows
TRUNCATE TABLE PerfTest;
SET SESSION cte_max_recursion_depth = 5000;

INSERT INTO PerfTest (id, label)              -- <- note its Duration
WITH RECURSIVE seq (n) AS (
    SELECT 1 UNION ALL SELECT n + 1 FROM seq WHERE n < 2000
)
SELECT n, CONCAT('row ', n) FROM seq;

SELECT COUNT(*) AS rows_after_bulk FROM PerfTest;

-- Result: the bulk insert finishes much faster because it is one
-- statement / one commit, instead of 2000 separate statements and commits.
-- Measured on this PC: 2000 single inserts = 8.43 s, one bulk insert = 30.68 ms
-- (about 275x faster).

