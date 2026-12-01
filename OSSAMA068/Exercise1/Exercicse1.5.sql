-- ---------- 1.5 INSERT ... SELECT ----------
CREATE TABLE HighEarners LIKE Staff;

INSERT INTO HighEarners
SELECT * FROM Staff
WHERE Salary >= 35000;

-- >>> SCREENSHOT: exercise_highearners.png
SELECT * FROM HighEarners;