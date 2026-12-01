-- ---------- 1.3 Insert with NULL value ----------
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S007', 'Peter', 'Miller', 'Trainee', NULL, '1997-04-10');

SELECT * FROM Staff;
