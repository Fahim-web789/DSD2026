-- ---------- 1.10 (optional) make the speed difference visible: 1000 rows ----------
CREATE TABLE PerfSingle (ID INT PRIMARY KEY, Name VARCHAR(50));
CREATE TABLE PerfBulk   LIKE PerfSingle;

DELIMITER //
CREATE PROCEDURE SingleInsertLoop()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 1000 DO
        INSERT INTO PerfSingle VALUES (i, CONCAT('Name', i));
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

SET @t = NOW(6);
CALL SingleInsertLoop();
SET @single_ms = TIMESTAMPDIFF(MICROSECOND, @t, NOW(6)) / 1000;

SET SESSION cte_max_recursion_depth = 2000;
SET @t = NOW(6);
INSERT INTO PerfBulk (ID, Name)
WITH RECURSIVE nums AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM nums WHERE n < 1000
)
SELECT n, CONCAT('Name', n) FROM nums;
SET @bulk_ms = TIMESTAMPDIFF(MICROSECOND, @t, NOW(6)) / 1000;

SELECT @single_ms AS single_1000_inserts_ms,
       @bulk_ms   AS bulk_1000_rows_ms,
       (SELECT COUNT(*) FROM PerfSingle) AS single_rows,
       (SELECT COUNT(*) FROM PerfBulk)   AS bulk_rows;