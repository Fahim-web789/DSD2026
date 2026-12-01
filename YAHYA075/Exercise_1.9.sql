USE dsd2026;

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT 'S012', 'Nina', 'Hall', 'Analyst', 32000, '1995-05-25'
FROM DUAL
WHERE 32000 BETWEEN 20000 AND 60000;

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT 'S013', 'Omar', 'King', 'Analyst', 90000, '1996-10-03'
FROM DUAL
WHERE 90000 BETWEEN 20000 AND 60000;

SELECT * FROM Staff WHERE StaffID IN ('S012', 'S013');