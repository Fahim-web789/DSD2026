DROP DATABASE IF EXISTS DreamHome;
CREATE DATABASE DreamHome;
USE DreamHome;
-- Exercise 1.1:
CREATE TABLE Staff (
    StaffID     VARCHAR(10) PRIMARY KEY,
    FirstName   VARCHAR(50),
    LastName    VARCHAR(50),
    Position    VARCHAR(50),
    Salary      DECIMAL(10,2),
    DOB         DATE
);

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15');

SELECT * FROM Staff;

-- Exercise 1.2:
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES
    ('S002', 'Aarav',  'Sharma',   'Clerk',      28000, '2001-03-10'),
    ('S003', 'Priya',  'Thapa',    'Supervisor', 38000, '2002-07-22'),
    ('S004', 'Rohan',  'Gupta',    'Clerk',      27000, '2000-11-05'),
    ('S005', 'Ananya', 'Joshi',    'Manager',    47000, '2003-01-30'),
    ('S006', 'Bishal', 'Adhikari', 'Analyst',    36000, '2004-09-14');

SELECT * FROM Staff;

-- Exercise 1.3:
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S007', 'Frank', 'Miller', 'Trainee', NULL, '2000-02-18');

SELECT * FROM Staff WHERE Salary IS NULL;

-- Exercise 1.4:
INSERT INTO Staff (LastName, StaffID, FirstName, Position, Salary, DOB)
VALUES ('Thompson', 'S008', 'Jessica', 'Supervisor', 38000, '1991-06-20');

SELECT * FROM Staff WHERE StaffID = 'S008';

-- Exercise 1.5:
CREATE TABLE HighEarners (
    StaffID     VARCHAR(10) PRIMARY KEY,
    FirstName   VARCHAR(50),
    LastName    VARCHAR(50),
    Position    VARCHAR(50),
    Salary      DECIMAL(10,2),
    DOB         DATE
);
INSERT INTO HighEarners (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT StaffID, FirstName, LastName, Position, Salary, DOB
FROM Staff
WHERE Salary >= 35000;

SELECT * FROM HighEarners;

-- Exercise 1.6:
CREATE TABLE Product (
    ProductID   INT AUTO_INCREMENT PRIMARY KEY,
    Name        VARCHAR(100) NOT NULL,
    Price       DECIMAL(10,2) DEFAULT 0.00,
    Quantity    INT DEFAULT 0,
    CreatedAt   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Product (Name, Price, Quantity)
VALUES ('Laptop', 1200.00, 15);

INSERT INTO Product (Name)
VALUES ('Mouse');

SELECT * FROM Product;

-- Exercise 1.7:
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Senior Manager', 50000, '1980-05-15')
ON DUPLICATE KEY UPDATE
    Position = 'Senior Manager',
    Salary   = 50000;

SELECT * FROM Staff WHERE StaffID = 'S001';

-- Exercise 1.8:
CREATE TABLE Department (
    DeptID     INT AUTO_INCREMENT PRIMARY KEY,
    DeptName   VARCHAR(50) NOT NULL UNIQUE
);

ALTER TABLE Staff
ADD COLUMN DeptID INT,
ADD CONSTRAINT fk_dept FOREIGN KEY (DeptID) REFERENCES Department(DeptID);

INSERT INTO Department (DeptName) VALUES ('Sales'), ('IT'), ('HR');

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB, DeptID)
VALUES ('S009', 'Grace', 'Lee', 'Developer', 42000, '1993-04-12', 2);

SELECT s.StaffID, s.FirstName, s.LastName, d.DeptName
FROM Staff s
LEFT JOIN Department d ON s.DeptID = d.DeptID
WHERE s.StaffID = 'S009';

-- Exercise 1.9: 
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT 'S010', 'Henry', 'Clark', 'Analyst', 39000, '1988-12-01'
WHERE 39000 BETWEEN 20000 AND 60000
  AND NOT EXISTS (SELECT 1 FROM Staff WHERE StaffID = 'S010');

-- Exercise 1.10:

-- Create the table
CREATE TABLE Bench (
    ID  INT AUTO_INCREMENT PRIMARY KEY,
    Val INT
);

-- 1. Single Insert 
SET @t1 = NOW(6);
INSERT INTO Bench (Val) VALUES (1);
SELECT TIMEDIFF(NOW(6), @t1) AS single_insert_time;

-- 2. Bulk Insert
TRUNCATE TABLE Bench;
SET @t2 = NOW(6);
INSERT INTO Bench (Val)
VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
       (11),(12),(13),(14),(15),(16),(17),(18),(19),(20);
SELECT TIMEDIFF(NOW(6), @t2) AS bulk_insert_time;