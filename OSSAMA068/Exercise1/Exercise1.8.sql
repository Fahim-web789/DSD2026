-- ---------- 1.8 Related tables / referential integrity ----------
CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL
);

INSERT INTO Department (DepartmentID, DepartmentName)
VALUES (1,'Management'),(2,'Analytics'),(3,'Development'),(4,'Training'),(5,'Support');

ALTER TABLE Staff ADD DepartmentID INT;

ALTER TABLE Staff
ADD CONSTRAINT fk_staff_department
FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID);

UPDATE Staff
SET DepartmentID = CASE
    WHEN Position IN ('Manager','Supervisor') THEN 1
    WHEN Position = 'Analyst' THEN 2
    WHEN Position = 'Developer' THEN 3
    WHEN Position = 'Trainee' THEN 4
END
WHERE DepartmentID IS NULL;

-- optional: shows the foreign key rejecting a department that does not exist (ERROR 1452)
-- INSERT INTO Staff (StaffID, FirstName, LastName, DepartmentID) VALUES ('S099','Test','User',99);

-- >>> SCREENSHOT: exercise_departments.png
SELECT Staff.StaffID, Staff.FirstName, Staff.LastName, Staff.Position, Department.DepartmentName
FROM Staff
JOIN Department ON Staff.DepartmentID = Department.DepartmentID;