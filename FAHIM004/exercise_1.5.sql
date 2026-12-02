-- Exercise 1.5: Create HighEarners table

-- Exercise 1.5: Copy high-earning staff

INSERT INTO HighEarners
    (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT
    StaffID, FirstName, LastName, Position, Salary, DOB
FROM Staff
WHERE Salary >= 35000;
