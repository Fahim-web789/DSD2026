USE DreamHome;

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT 'S010', 'Henry', 'Clark', 'Analyst', 39000, '1988-12-01'
WHERE 39000 BETWEEN 20000 AND 60000
  AND NOT EXISTS (SELECT 1 FROM Staff WHERE StaffID = 'S010');
