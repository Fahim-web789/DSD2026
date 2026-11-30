CREATE DATABASE DreamHome;
USE DreamHome;

CREATE TABLE Staff (
    staffNo VARCHAR(10) PRIMARY KEY,
    fName VARCHAR(50),
    lName VARCHAR(50),
    position VARCHAR(50),
    salary DECIMAL(10, 2),
    DOB DATE
);

INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15');

SELECT * FROM Staff;

-- Exercise 1.2: Insert Multiple Records (5 staff members in one statement)
INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB)
VALUES
    ('S002', 'Ann', 'Beech', 'Assistant', 24000, '1985-11-10'),
    ('S003', 'David', 'Ford', 'Supervisor', 36000, '1988-03-24'),
    ('S004', 'Mary', 'Howe', 'Assistant', 22000, '1990-07-19'),
    ('S005', 'Susan', 'Brand', 'Manager', 48000, '1979-09-03'),
    ('S006', 'Sarah', 'Johnson', 'Analyst', 32000, '1992-01-12');

SELECT * FROM Staff;

-- Exercise 1.3: Insert with NULL Values (Insert a staff member without salary)
INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB)
VALUES ('S007', 'Peter', 'Miller', 'Trainee', NULL, '1995-04-18');

SELECT * FROM Staff;

-- Exercise 1.4: Insert with Different Column Order
INSERT INTO Staff (lName, staffNo, fName, position, salary, DOB)
VALUES ('Thompson', 'S008', 'Jessica', 'Supervisor', 38000, '1991-06-20');

SELECT * FROM Staff;

-- Exercise 1.5: Bulk Insert with INSERT ... SELECT (salary >= 35000)
CREATE TABLE HighEarners (
    staffNo VARCHAR(10) PRIMARY KEY,
    fName VARCHAR(50),
    lName VARCHAR(50),
    position VARCHAR(50),
    salary DECIMAL(10, 2),
    DOB DATE
);

INSERT INTO HighEarners (staffNo, fName, lName, position, salary, DOB)
SELECT staffNo, fName, lName, position, salary, DOB
FROM Staff
WHERE salary >= 35000;

SELECT * FROM HighEarners;

-- Exercise 1.6: Insert with DEFAULT Values
CREATE TABLE Product (
    productId INT PRIMARY KEY,
    productName VARCHAR(100) NOT NULL,
    category VARCHAR(50) DEFAULT 'General',
    price DECIMAL(10, 2) DEFAULT 0.00,
    inStock BOOLEAN DEFAULT TRUE
);

INSERT INTO Product (productId, productName)
VALUES (1, 'Wireless Mouse');

INSERT INTO Product (productId, productName, category, price, inStock)
VALUES (2, 'Mechanical Keyboard', 'Electronics', 75.00, TRUE);

SELECT * FROM Product;

-- Exercise 1.7: Insert and Handle Duplicate Key Prevention
INSERT IGNORE INTO Staff (staffNo, fName, lName, position, salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15');

INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB)
VALUES ('S009', 'Daniel', 'Clark', 'Developer', 34000, '1993-08-25')
ON DUPLICATE KEY UPDATE
    position = VALUES(position),
    salary = VALUES(salary);

INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB)
VALUES ('S009', 'Daniel', 'Clark', 'Developer', 37000, '1993-08-25')
ON DUPLICATE KEY UPDATE
    position = VALUES(position),
    salary = VALUES(salary);

SELECT * FROM Staff;

-- Exercise 1.8: Insert with Foreign Key and Referential Integrity
CREATE TABLE Department (
    deptNo VARCHAR(10) PRIMARY KEY,
    deptName VARCHAR(100) NOT NULL,
    mgrStaffNo VARCHAR(10),
    CONSTRAINT fk_dept_manager
        FOREIGN KEY (mgrStaffNo) REFERENCES Staff(staffNo)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

INSERT INTO Department (deptNo, deptName, mgrStaffNo)
VALUES
    ('D001', 'Management', 'S001'),
    ('D002', 'Operations', 'S005');

INSERT INTO Department (deptNo, deptName, mgrStaffNo)
VALUES ('D003', 'InvalidDept', 'S999');

SELECT * FROM Department;

-- Exercise 1.9: Conditional Insert Based on Business Logic
INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB)
SELECT 'S010', 'Liam', 'Carter', 'Coordinator', 30000.00, '1994-02-14'
WHERE 30000.00 BETWEEN 25000.00 AND 45000.00;

INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB)
SELECT 'S011', 'Noah', 'Brooks', 'Director', 90000.00, '1982-11-05'
WHERE 90000.00 BETWEEN 25000.00 AND 45000.00;

SELECT * FROM Staff;

-- Exercise 1.10: Performance Comparison - Single vs Bulk Insert
CREATE TABLE IF NOT EXISTS InsertPerfTest (
    id INT PRIMARY KEY,
    label VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO InsertPerfTest (id, label) VALUES (1, 'Single Row 1');
INSERT INTO InsertPerfTest (id, label) VALUES (2, 'Single Row 2');
INSERT INTO InsertPerfTest (id, label) VALUES (3, 'Single Row 3');
INSERT INTO InsertPerfTest (id, label) VALUES (4, 'Single Row 4');
INSERT INTO InsertPerfTest (id, label) VALUES (5, 'Single Row 5');

INSERT INTO InsertPerfTest (id, label)
VALUES
    (6, 'Bulk Row 1'),
    (7, 'Bulk Row 2'),
    (8, 'Bulk Row 3'),
    (9, 'Bulk Row 4'),
    (10, 'Bulk Row 5');

SELECT COUNT(*) AS total_rows FROM InsertPerfTest;
SELECT * FROM InsertPerfTest;