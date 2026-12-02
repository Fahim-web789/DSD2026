CREATE TABLE TestSingle (ID INT PRIMARY KEY, Val VARCHAR(20));
CREATE TABLE TestBulk   (ID INT PRIMARY KEY, Val VARCHAR(20));

-- Single inserts
INSERT INTO TestSingle VALUES (1, 'A');
INSERT INTO TestSingle VALUES (2, 'B');
INSERT INTO TestSingle VALUES (3, 'C');
INSERT INTO TestSingle VALUES (4, 'D');
INSERT INTO TestSingle VALUES (5, 'E');

-- Bulk insert
INSERT INTO TestBulk VALUES (1,'A'),(2,'B'),(3,'C'),(4,'D'),(5,'E');

SELECT * FROM TestSingle;
SELECT * FROM TestBulk;