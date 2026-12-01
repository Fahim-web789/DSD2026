USE dsd2026;

-- Exercise 1.2: Insert Multiple Records
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES
    ('S002', 'Sarah',   'Johnson', 'Analyst',   30000, '1988-03-22'),
    ('S003', 'Michael', 'Brown',   'Developer', 40000, '1985-11-10'),
    ('S004', 'Emily',   'Davis',   'Analyst',   28000, '1992-07-08'),
    ('S005', 'David',   'Wilson',  'Developer', 36000, '1990-01-30'),
    ('S006', 'Laura',   'Taylor',  'Trainee',   20000, '1999-09-12');

SELECT * FROM Staff;