
-- Exercise 1.1

DROP TABLE IF EXISTS HighEarners;
DROP TABLE IF EXISTS Staff;
DROP TABLE IF EXISTS Product;
DROP TABLE IF EXISTS Department;
DROP TABLE IF EXISTS SingleInsertTest;
DROP TABLE IF EXISTS BulkInsertTest;

CREATE TABLE Staff (
    StaffID VARCHAR(10) PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Position VARCHAR(50),
    Salary DECIMAL(10,2),
    DOB DATE
);

INSERT INTO Staff
VALUES ('S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15');

SELECT * FROM Staff;


-- Exercise 1.2

INSERT INTO Staff
VALUES
('S002', 'Ibrahim', 'Khan', 'Analyst', 32000, '1995-03-12'),
('S003', 'Abudy', 'Rahman', 'Developer', 40000, '1992-07-20'),
('S004', 'Jia', 'Chen', 'Analyst', 28000, '1998-11-05'),
('S005', 'Mirwais', 'Ahmad', 'Developer', 42000, '1990-01-15'),
('S006', 'Mejba', 'Hossain', 'Trainee', 22000, '2000-09-25');

SELECT * FROM Staff;


-- Exercise 1.3

INSERT INTO Staff
VALUES ('S007', 'Abudy', 'Karim', 'Trainee', NULL, '1999-04-10');

SELECT * FROM Staff;


-- Exercise 1.4

INSERT INTO Staff (LastName, StaffID, FirstName, Position, Salary, DOB)
VALUES ('Thompson', 'S008', 'Jessica', 'Supervisor', 38000, '1991-06-20');

SELECT * FROM Staff;


-- Exercise 1.5

CREATE TABLE HighEarners LIKE Staff;

INSERT INTO HighEarners
SELECT * FROM Staff
WHERE Salary >= 35000;

SELECT * FROM HighEarners;


-- Exercise 1.6

CREATE TABLE Product (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    Category VARCHAR(50) DEFAULT 'General',
    Stock INT DEFAULT 0
);

INSERT INTO Product
VALUES (1, 'Laptop', 5000, 'Electronics', 10);

INSERT INTO Product (ProductID, ProductName, Price)
VALUES (2, 'Notebook', 100);

SELECT * FROM Product;


-- Exercise 1.7

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT 'S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15'
WHERE NOT EXISTS (
    SELECT 1
    FROM Staff
    WHERE StaffID = 'S001'
);

SELECT * FROM Staff;


-- Exercise 1.8

CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);

ALTER TABLE Staff
ADD DepartmentID INT;

ALTER TABLE Staff
ADD CONSTRAINT fk_department
FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID);

INSERT INTO Department
VALUES
(1, 'IT'),
(2, 'HR');

INSERT INTO Staff
(StaffID, FirstName, LastName, Position, Salary, DOB, DepartmentID)
VALUES
('S009', 'Jia', 'Chen', 'Developer', 39000, '1994-02-15', 1),
('S010', 'Mirwais', 'Ahmad', 'Assistant', 30000, '1997-06-22', 2);

SELECT * FROM Department;
SELECT * FROM Staff;


-- Exercise 1.9

INSERT INTO Staff
(StaffID, FirstName, LastName, Position, Salary, DOB, DepartmentID)
SELECT 'S011', 'Mejba', 'Hossain', 'Developer', 45000, '1996-08-18', 1
WHERE 45000 BETWEEN 20000 AND 50000;

SELECT * FROM Staff;


-- Exercise 1.10

CREATE TABLE SingleInsertTest (
    ID INT PRIMARY KEY,
    Name VARCHAR(50)
);

-- Single inserts

INSERT INTO SingleInsertTest VALUES (1, 'Ibrahim');
INSERT INTO SingleInsertTest VALUES (2, 'Abudy');
INSERT INTO SingleInsertTest VALUES (3, 'Jia');
INSERT INTO SingleInsertTest VALUES (4, 'Mirwais');
INSERT INTO SingleInsertTest VALUES (5, 'Mejba');

SELECT * FROM SingleInsertTest;


-- Bulk insert

CREATE TABLE BulkInsertTest (
    ID INT PRIMARY KEY,
    Name VARCHAR(50)
);

INSERT INTO BulkInsertTest
VALUES
(1, 'Ibrahim'),
(2, 'Abudy'),
(3, 'Jia'),
(4, 'Mirwais'),
(5, 'Mejba');

SELECT * FROM BulkInsertTest;
