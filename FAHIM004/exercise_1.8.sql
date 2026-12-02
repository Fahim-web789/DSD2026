USE studentdb;

-- Delete old Staff table so we recreate it with DeptID and foreign key
DROP TABLE IF EXISTS Staff;
DROP TABLE IF EXISTS Department;

CREATE TABLE Department (
    DeptID CHAR(3) PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);

CREATE TABLE Staff (
    StaffID CHAR(4) PRIMARY KEY,
    FirstName VARCHAR(30),
    LastName VARCHAR(30),
    Position VARCHAR(30),
    Salary DECIMAL(10,2),
    DOB DATE,
    DeptID CHAR(3),
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

INSERT IGNORE INTO Department (DeptID, DeptName)
VALUES
('D01', 'Sales'),
('D02', 'IT'),
('D03', 'HR');

INSERT IGNORE INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB, DeptID)
VALUES
('S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15', 'D01'),
('S002', 'Sarah', 'Johnson', 'Analyst', 32000, '1988-11-02', 'D02'),
('S003', 'Mark', 'Brown', 'Clerk', 28000, '1993-03-10', 'D03');

SELECT * FROM Department;
SELECT * FROM Staff;
