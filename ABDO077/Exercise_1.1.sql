CREATE DATABASE IF NOT EXISTS dsd2026;
USE dsd2026;

-- Exercise 1.1: Insert a Single Record
DROP TABLE IF EXISTS Staff;

CREATE TABLE Staff (
    StaffID   VARCHAR(5)    PRIMARY KEY,
    FirstName VARCHAR(50)   NOT NULL,
    LastName  VARCHAR(50)   NOT NULL,
    Position  VARCHAR(30)   NOT NULL,
    Salary    DECIMAL(10,2) NULL,
    DOB       DATE
);

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15');

SELECT * FROM Staff;