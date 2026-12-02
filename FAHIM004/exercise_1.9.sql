USE studentdb;

-- 1. Select all staff from IT department (DeptID = 'D02')
SELECT * FROM Staff
WHERE DeptID = 'D02';

-- 2. Select staff whose salary is greater than 30000
SELECT FirstName, LastName, Salary
FROM Staff
WHERE Salary > 30000;

-- 3. AND: Staff in Sales AND salary > 40000
SELECT * FROM Staff
WHERE DeptID = 'D01' AND Salary > 40000;

-- 4. OR: Staff in HR OR position is 'Manager'
SELECT * FROM Staff
WHERE DeptID = 'D03' OR Position = 'Manager';
