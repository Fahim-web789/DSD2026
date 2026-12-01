USE dsd2026;

CREATE TABLE Department (
    DeptID   INT PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL UNIQUE
);

ALTER TABLE Staff ADD COLUMN DeptID INT NULL;

ALTER TABLE Staff
ADD CONSTRAINT fk_staff_dept
FOREIGN KEY (DeptID) REFERENCES Department(DeptID);

INSERT INTO Department (DeptID, DeptName)
VALUES (1, 'Management'), (2, 'IT'), (3, 'Finance');

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB, DeptID)
VALUES ('S011', 'Mark', 'Evans', 'Developer', 37000, '1994-08-01', 2);

SELECT s.StaffID, s.FirstName, s.LastName, d.DeptName
FROM Staff s
JOIN Department d ON s.DeptID = d.DeptID;