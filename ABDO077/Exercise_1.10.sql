USE dsd2026;

DROP TABLE IF EXISTS PerfTest;

CREATE TABLE PerfTest (
    ID   INT PRIMARY KEY,
    Name VARCHAR(20)
);

INSERT INTO PerfTest VALUES (1, 'A');
INSERT INTO PerfTest VALUES (2, 'B');
INSERT INTO PerfTest VALUES (3, 'C');
INSERT INTO PerfTest VALUES (4, 'D');
INSERT INTO PerfTest VALUES (5, 'E');

INSERT INTO PerfTest VALUES
    (6, 'F'),
    (7, 'G'),
    (8, 'H'),
    (9, 'I'),
    (10, 'J');

SELECT * FROM PerfTest;

DROP TABLE PerfTest;