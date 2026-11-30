/*
SQL PRACTICE - EXERCISE SET 1: BASIC INSERT OPERATIONS
Student Folder / Branch: RONY100
Database: sql_practice
DBMS: MySQL

*/

CREATE DATABASE IF NOT EXISTS sql_practice
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_general_ci;

USE sql_practice;


--EXERCISE 1.1 - Insert a Single Record


CREATE TABLE IF NOT EXISTS Staff (
    StaffID   VARCHAR(10) PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName  VARCHAR(50),
    Position  VARCHAR(50),
    Salary    DECIMAL(10,2),
    DOB       DATE
);

INSERT IGNORE INTO Staff
    (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES
    ('S001', 'John', 'Smith', 'Manager', 45000.00, '1980-05-15');


--EXERCISE 1.2 - Insert Multiple Records


INSERT IGNORE INTO Staff
    (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES
    ('S002', 'Sarah',  'Johnson', 'Analyst',   30000.00, '1995-03-10'),
    ('S003', 'David',  'Brown',   'Developer', 40000.00, '1992-04-15'),
    ('S004', 'Michael','Wilson',  'Manager',   50000.00, '1985-06-20'),
    ('S005', 'Emma',   'Davis',   'Trainee',   20000.00, '2000-07-25'),
    ('S006', 'Robert', 'Taylor',  'Analyst',   28000.00, '1996-08-12');



   --EXERCISE 1.3 - Insert with NULL Values


INSERT IGNORE INTO Staff
    (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES
    ('S007', 'Peter', 'Miller', 'Developer', NULL, '1994-02-15');


 --EXERCISE 1.4 - Insert with Different Column Order
   

INSERT IGNORE INTO Staff
    (LastName, StaffID, FirstName, Position, Salary, DOB)
VALUES
    ('Thompson', 'S008', 'Jessica', 'Supervisor', 38000.00, '1991-06-20');



--EXERCISE 1.5 - Bulk Insert with INSERT ... SELECT


CREATE TABLE IF NOT EXISTS HighEarners LIKE Staff;

INSERT IGNORE INTO HighEarners
    (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT
    StaffID, FirstName, LastName, Position, Salary, DOB
FROM Staff
WHERE Salary >= 35000.00;



--EXERCISE 1.6 - Insert with DEFAULT Values
  

CREATE TABLE IF NOT EXISTS Product (
    ProductID   INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Category    VARCHAR(50) DEFAULT 'General',
    Price       DECIMAL(10,2) DEFAULT 0.00,
    Stock       INT DEFAULT 0
);

-- Insert products while allowing the optional columns to use their defaults.
INSERT INTO Product (ProductName)
SELECT 'Laptop'
WHERE NOT EXISTS (
    SELECT 1 FROM Product WHERE ProductName = 'Laptop'
);

INSERT INTO Product (ProductName)
SELECT 'Keyboard'
WHERE NOT EXISTS (
    SELECT 1 FROM Product WHERE ProductName = 'Keyboard'
);

INSERT INTO Product (ProductName)
SELECT 'Mouse'
WHERE NOT EXISTS (
    SELECT 1 FROM Product WHERE ProductName = 'Mouse'
);



--EXERCISE 1.7 - Duplicate Key Prevention

INSERT IGNORE INTO Staff
    (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES
    ('S009', 'Daniel', 'Clark', 'Developer', 42000.00, '1994-11-10');



--EXERCISE 1.8 - Multi-Table Insert (Related Records)


CREATE TABLE IF NOT EXISTS Departments (
    DepartmentID   INT NOT NULL PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL
);

INSERT IGNORE INTO Departments (DepartmentID, DepartmentName)
VALUES
    (1, 'Software Engineering'),
    (2, 'Human Resources'),
    (3, 'Finance');

CREATE TABLE IF NOT EXISTS StaffDepartment (
    StaffID      VARCHAR(10) NOT NULL PRIMARY KEY,
    DepartmentID INT,
    INDEX (DepartmentID),
    CONSTRAINT fk_staffdepartment_department
        FOREIGN KEY (DepartmentID)
        REFERENCES Departments (DepartmentID)
);

INSERT IGNORE INTO StaffDepartment (StaffID, DepartmentID)
VALUES
    ('S001', 1),
    ('S003', 1),
    ('S002', 2),
    ('S004', 3);



  -- EXERCISE 1.9 - Conditional Insert Based on Business Logic

INSERT INTO Staff
    (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT
    'S010', 'Alex', 'Martin', 'Developer', 39000.00, '1995-03-12'
WHERE
    39000.00 BETWEEN 30000.00 AND 50000.00
    AND NOT EXISTS (
        SELECT 1 FROM Staff WHERE StaffID = 'S010'
    );



   --EXERCISE 1.10 - Performance Comparison: Single vs Bulk Insert

CREATE TABLE IF NOT EXISTS InsertTest (
    ID   INT NOT NULL PRIMARY KEY,
    Name VARCHAR(50)
);

-- Single-row INSERT statements
INSERT IGNORE INTO InsertTest (ID, Name) VALUES (1, 'John');
INSERT IGNORE INTO InsertTest (ID, Name) VALUES (2, 'David');
INSERT IGNORE INTO InsertTest (ID, Name) VALUES (3, 'Sarah');

-- One bulk INSERT statement
INSERT IGNORE INTO InsertTest (ID, Name)
VALUES
    (4, 'Michael'),
    (5, 'Emma'),
    (6, 'Robert');


/* 
   VERIFICATION QUERIES
   Run these SELECT statements to inspect the final results.
 */

SELECT * FROM Staff ORDER BY StaffID;

SELECT * FROM HighEarners ORDER BY StaffID;

SELECT * FROM Product ORDER BY ProductID;

SELECT * FROM Departments ORDER BY DepartmentID;

SELECT * FROM StaffDepartment ORDER BY StaffID;

SELECT * FROM InsertTest ORDER BY ID;

/* End of Exercise Set 1 */
