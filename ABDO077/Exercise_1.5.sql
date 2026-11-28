USE dsd2026;

-- Exercise 1.5: Bulk Insert with INSERT ... SELECT
-- Step 1: create the new table
DROP TABLE IF EXISTS HighEarners;

CREATE TABLE HighEarners (
    StaffID   VARCHAR(5)    PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName  VARCHAR(50),
    Position  VARCHAR(30),
    Salary    DECIMAL(10,2)
);

-- Step 2: copy staff earning 35000 or more
INSERT INTO HighEarners (StaffID, FirstName, LastName, Position, Salary)
SELECT StaffID, FirstName, LastName, Position, Salary
FROM Staff
WHERE Salary >= 35000;

SELECT * FROM HighEarners;