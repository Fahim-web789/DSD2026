USE DreamHome;

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Senior Manager', 50000, '1980-05-15')
ON DUPLICATE KEY UPDATE
    Position = 'Senior Manager',
    Salary   = 50000;

SELECT * FROM Staff WHERE StaffID = 'S001';
