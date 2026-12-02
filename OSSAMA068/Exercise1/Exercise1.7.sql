-- ---------- 1.7 Safe insert / duplicate check ----------
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT 'S009', 'Adam', 'Wilson', 'Analyst', 33000, '1996-08-14'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM Staff WHERE StaffID = 'S009');   -- 1 row affected

-- run the SAME statement again: 0 rows affected = duplicate prevented
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT 'S009', 'Adam', 'Wilson', 'Analyst', 33000, '1996-08-14'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM Staff WHERE StaffID = 'S009');   -- 0 rows affected