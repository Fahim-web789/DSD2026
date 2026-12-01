USE dsd2026;

-- Exercise 1.3: Insert with NULL Values
-- Method 1: write NULL explicitly
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S007', 'Peter', 'Miller', 'Trainee', NULL, '2000-04-18');

-- Method 2: leave the Salary column out (it becomes NULL automatically)
INSERT INTO Staff (StaffID, FirstName, LastName, Position, DOB)
VALUES ('S009', 'Robert', 'Clark', 'Developer', '1987-12-05');

SELECT * FROM Staff WHERE Salary IS NULL;