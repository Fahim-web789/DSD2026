USE DreamHome;

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S007', 'Frank', 'Miller', 'Trainee', NULL, '2000-02-18');

SELECT * FROM Staff WHERE Salary IS NULL;
