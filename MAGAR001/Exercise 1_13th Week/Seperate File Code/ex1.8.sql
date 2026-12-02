USE DreamHome;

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
