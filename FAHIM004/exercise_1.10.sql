USE studentdb;

-- INNER JOIN: match staff with their department
SELECT 
    s.StaffID,
    s.FirstName,
    s.LastName,
    s.Position,
    s.Salary,
    d.DeptName
FROM Staff s
INNER JOIN Department d
ON s.DeptID = d.DeptID;

-- Bonus filtered JOIN: only show IT department staff
SELECT 
    s.StaffID,
    s.FirstName,
    s.LastName,
    d.DeptName
FROM Staff s
INNER JOIN Department d
ON s.DeptID = d.DeptID
WHERE d.DeptName = 'IT';
