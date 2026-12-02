-- ---------- 1.2 Insert multiple records (one statement) ----------

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES
('S002', 'Sarah', 'Johnson', 'Analyst', 32000, '1995-03-12'),
('S003', 'Michael', 'Brown', 'Developer', 40000, '1992-07-21'),
('S004', 'Emma', 'Wilson', 'Analyst', 28000, '1998-11-05'),
('S005', 'David', 'Taylor', 'Developer', 42000, '1990-02-18'),
('S006', 'Lisa', 'Anderson', 'Trainee', 18000, '2000-09-25');

SELECT * FROM Staff;