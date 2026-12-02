USE DreamHome;

CREATE TABLE HighEarners (
    StaffID     VARCHAR(10) PRIMARY KEY,
    FirstName   VARCHAR(50),
    LastName    VARCHAR(50),
    Position    VARCHAR(50),
    Salary      DECIMAL(10,2),
    DOB         DATE
);

INSERT INTO HighEarners (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT StaffID, FirstName, LastName, Position, Salary, DOB
FROM Staff
WHERE Salary >= 35000;

SELECT * FROM HighEarners;
