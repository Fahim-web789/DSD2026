USE dsd2026;

INSERT IGNORE INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15');

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT 'S010', 'Anna', 'Lee', 'Developer', 39000, '1993-02-14'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM Staff WHERE StaffID = 'S010');

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Manager', 47000, '1980-05-15') AS new
ON DUPLICATE KEY UPDATE Salary = new.Salary;

SELECT * FROM Staff;