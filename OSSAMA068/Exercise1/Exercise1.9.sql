-- ---------- 1.9 Conditional insert (salary range 25000-40000) ----------
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB, DepartmentID)
SELECT 'S010', 'Robert', 'King', 'Analyst', 36000, '1994-02-15', 2
FROM DUAL
WHERE 36000 BETWEEN 25000 AND 40000;     -- inserted

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB, DepartmentID)
SELECT 'S011', 'Test', 'TooHigh', 'Analyst', 90000, '1995-01-01', 2
FROM DUAL
WHERE 90000 BETWEEN 25000 AND 40000;     -- 0 rows affected (condition not met)

SELECT StaffID, FirstName, LastName, Salary FROM Staff WHERE StaffID IN ('S010','S011');