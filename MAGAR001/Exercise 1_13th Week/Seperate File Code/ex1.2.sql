USE DreamHome;

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES
    ('S002', 'Aarav',  'Sharma',   'Clerk',      28000, '2001-03-10'),
    ('S003', 'Priya',  'Thapa',    'Supervisor', 38000, '2002-07-22'),
    ('S004', 'Rohan',  'Gupta',    'Clerk',      27000, '2000-11-05'),
    ('S005', 'Ananya', 'Joshi',    'Manager',    47000, '2003-01-30'),
    ('S006', 'Bishal', 'Adhikari', 'Analyst',    36000, '2004-09-14');

SELECT * FROM Staff;
