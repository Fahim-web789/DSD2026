USE DreamHome;

CREATE TABLE Bench (
    ID  INT AUTO_INCREMENT PRIMARY KEY,
    Val INT
);

SET @t1 = NOW(6);
INSERT INTO Bench (Val) VALUES (1);
SELECT TIMEDIFF(NOW(6), @t1) AS single_insert_time;

TRUNCATE TABLE Bench;
SET @t2 = NOW(6);
INSERT INTO Bench (Val)
VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
       (11),(12),(13),(14),(15),(16),(17),(18),(19),(20);
SELECT TIMEDIFF(NOW(6), @t2) AS bulk_insert_time;
