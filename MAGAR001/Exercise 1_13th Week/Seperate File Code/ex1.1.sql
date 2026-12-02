CREATE DATABASE IF NOT EXISTS DreamHome;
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