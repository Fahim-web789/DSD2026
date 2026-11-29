-- CHALLENGE 3 - Audit Trail
-- Run the whole tab. Each run rebuilds only this exercise's practice tables.
CREATE DATABASE IF NOT EXISTS sql_practice_7ffa9ac1_28 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sql_practice_7ffa9ac1_28;
DROP PROCEDURE IF EXISTS sp_test_balance;
DROP PROCEDURE IF EXISTS sp_batch_insert_with_rollback;
DROP PROCEDURE IF EXISTS sp_single_inserts;
DROP PROCEDURE IF EXISTS sp_demo_fk_error;
DROP TABLE IF EXISTS Staff;
DROP TABLE IF EXISTS HighEarners;
DROP TABLE IF EXISTS Department;
DROP TABLE IF EXISTS Product;
DROP TABLE IF EXISTS SalaryAudit;
DROP TABLE IF EXISTS PerformanceTest;

-- Rebuild the data used by this exercise.
CREATE TABLE Staff (
    staff_id       VARCHAR(5)    NOT NULL,
    first_name     VARCHAR(50)   NOT NULL,
    last_name      VARCHAR(50)   NOT NULL,
    position       VARCHAR(30)   NOT NULL,
    salary         DECIMAL(10,2) NULL,
    dob            DATE          NULL,
    department_id  VARCHAR(5)    NULL,
    is_active      TINYINT       NOT NULL DEFAULT 1,
    created_at     TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_staff PRIMARY KEY (staff_id)
);
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000.00, '1980-05-15');
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob) VALUES
('S002', 'Sarah',    'Johnson',  'Analyst',    32000.00, '1985-03-22'),
('S003', 'Michael',  'Brown',    'Developer',  40000.00, '1990-07-10'),
('S004', 'Emily',    'Davis',    'Analyst',    29000.00, '1992-11-05'),
('S005', 'David',    'Wilson',   'Developer',  42000.00, '1988-01-30'),
('S006', 'Lisa',     'Anderson', 'Supervisor', 36000.00, '1987-09-14');
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob)
VALUES ('S007', 'Peter', 'Miller', 'Trainee', NULL, '1995-04-18');
INSERT INTO Staff (last_name, staff_id, first_name, position, salary, dob)
VALUES ('Thompson', 'S008', 'Jessica', 'Supervisor', 38000.00, '1991-06-20');
CREATE TABLE HighEarners LIKE Staff;
INSERT INTO HighEarners
SELECT * FROM Staff WHERE salary >= 35000;
CREATE TABLE Product (
    product_id    INT           NOT NULL AUTO_INCREMENT,
    product_name  VARCHAR(100)  NOT NULL,
    category      VARCHAR(50)   NOT NULL DEFAULT 'General',
    unit_price    DECIMAL(10,2) NOT NULL DEFAULT 9.99,
    stock_qty     INT           NOT NULL DEFAULT 0,
    is_available  TINYINT       NOT NULL DEFAULT 1,
    created_at    TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_product PRIMARY KEY (product_id)
);
INSERT INTO Product (product_name) VALUES ('Notebook');
INSERT INTO Product (product_name, category, unit_price)
VALUES ('Wireless Mouse', 'Electronics', 24.50);
INSERT INTO Product (product_name, category, unit_price, stock_qty, is_available)
VALUES ('Desk Lamp', 'Office', 35.00, 12, 0);
INSERT IGNORE INTO Staff (staff_id, first_name, last_name, position, salary, dob)
VALUES ('S002', 'Duplicate', 'Sarah', 'Analyst', 99999.00, '2000-01-01');
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob)
SELECT 'S009', 'Robert', 'Taylor', 'Analyst', 28000.00, '1993-12-02'
WHERE NOT EXISTS (SELECT 1 FROM Staff WHERE staff_id = 'S009');
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob)
SELECT 'S009', 'Robert', 'Taylor', 'Analyst', 28000.00, '1993-12-02'
WHERE NOT EXISTS (SELECT 1 FROM Staff WHERE staff_id = 'S009');
INSERT IGNORE INTO Staff (staff_id, first_name, last_name, position, salary, dob)
VALUES ('S011', 'Nancy', 'Clark', 'Trainee', 23000.00, '1996-10-08');
SET @previous_safe_updates = @@SESSION.sql_safe_updates;
SET SESSION sql_safe_updates = 0;
CREATE TABLE Department (
    dept_id    VARCHAR(5)  NOT NULL,
    dept_name  VARCHAR(50) NOT NULL,
    location   VARCHAR(50) NULL,
    CONSTRAINT pk_department PRIMARY KEY (dept_id),
    CONSTRAINT uq_department_name UNIQUE (dept_name)
);
INSERT INTO Department (dept_id, dept_name, location) VALUES
('D01', 'Information Technology', 'Floor 3'),
('D02', 'Sales',                  'Floor 1'),
('D03', 'Human Resources',        'Floor 2');
UPDATE Staff SET department_id = 'D01' WHERE staff_id IN ('S001', 'S002', 'S003', 'S005');
UPDATE Staff SET department_id = 'D02' WHERE staff_id IN ('S004', 'S008', 'S009');
UPDATE Staff SET department_id = 'D03' WHERE staff_id IN ('S006', 'S007', 'S011');
ALTER TABLE Staff
ADD CONSTRAINT fk_staff_department
FOREIGN KEY (department_id) REFERENCES Department(dept_id);
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob, department_id)
VALUES ('S012', 'Daniel', 'Lewis', 'Analyst', 22000.00, '1994-03-17', 'D02');
DELIMITER $$
CREATE PROCEDURE sp_demo_fk_error()
BEGIN
    DECLARE v_msg VARCHAR(255);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_msg = MESSAGE_TEXT;
        SELECT 'FOREIGN KEY ERROR (expected)' AS result, v_msg AS message;
    END;
    INSERT INTO Staff (staff_id, first_name, last_name, position, salary, department_id)
    VALUES ('S099', 'Bad', 'Department', 'Analyst', 30000.00, 'D99');
END$$
DELIMITER ;
SET SESSION sql_safe_updates = @previous_safe_updates;
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob, department_id)
SELECT 'S010', 'Jennifer', 'Martinez', 'Developer', 39000.00, '1989-08-25', 'D01'
WHERE 39000 BETWEEN 20000 AND 60000
  AND NOT EXISTS (SELECT 1 FROM Staff WHERE staff_id = 'S010');
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob, department_id)
SELECT 'S098', 'Too', 'Expensive', 'Developer', 90000.00, '1990-01-01', 'D01'
WHERE 90000 BETWEEN 20000 AND 60000
  AND NOT EXISTS (SELECT 1 FROM Staff WHERE staff_id = 'S098');
CREATE TABLE PerformanceTest (
    id    INT          NOT NULL AUTO_INCREMENT,
    name  VARCHAR(100) NOT NULL,
    CONSTRAINT pk_performance_test PRIMARY KEY (id)
);
DELIMITER $$
CREATE PROCEDURE sp_single_inserts(IN p_count INT)
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= p_count DO
        INSERT INTO PerformanceTest (name) VALUES (CONCAT('Single-', i));
        SET i = i + 1;
    END WHILE;
END$$
DELIMITER ;
CALL sp_single_inserts(500);
TRUNCATE TABLE PerformanceTest;
INSERT INTO PerformanceTest (name)
WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 500
)
SELECT CONCAT('Bulk-', n) FROM seq;
CREATE TABLE SalaryAudit (
    audit_id    INT           NOT NULL AUTO_INCREMENT,
    staff_id    VARCHAR(5)    NOT NULL,
    old_salary  DECIMAL(10,2) NULL,
    new_salary  DECIMAL(10,2) NULL,
    changed_at  TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    changed_by  VARCHAR(100)  NOT NULL,
    CONSTRAINT pk_salary_audit PRIMARY KEY (audit_id)
);
DELIMITER $$
CREATE TRIGGER trg_salary_audit
AFTER UPDATE ON Staff
FOR EACH ROW
BEGIN
    IF NOT (OLD.salary <=> NEW.salary) THEN
        INSERT INTO SalaryAudit (staff_id, old_salary, new_salary, changed_by)
        VALUES (OLD.staff_id, OLD.salary, NEW.salary, CURRENT_USER());
    END IF;
END$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER trg_staff_balance_before_delete
BEFORE DELETE ON Staff
FOR EACH ROW
BEGIN
    DECLARE v_managers   INT;
    DECLARE v_analysts   INT;
    DECLARE v_developers INT;

    SELECT COUNT(*) INTO v_managers
    FROM Staff
    WHERE position = 'Manager' AND staff_id <> OLD.staff_id;

    SELECT COUNT(*) INTO v_analysts
    FROM Staff
    WHERE position LIKE '%Analyst%' AND staff_id <> OLD.staff_id;

    SELECT COUNT(*) INTO v_developers
    FROM Staff
    WHERE position LIKE '%Developer%' AND staff_id <> OLD.staff_id;

    IF v_managers < 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Delete blocked: at least 1 Manager must remain';
    ELSEIF v_analysts < 2 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Delete blocked: at least 2 Analysts must remain';
    ELSEIF v_developers < 2 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Delete blocked: at least 2 Developers must remain';
    END IF;
END$$
DELIMITER ;
SET @previous_safe_updates = @@SESSION.sql_safe_updates;
SET SESSION sql_safe_updates = 0;
UPDATE Staff SET salary = 50000.00 WHERE staff_id = 'S001';
SET SESSION sql_safe_updates = @previous_safe_updates;
SET @previous_safe_updates = @@SESSION.sql_safe_updates;
SET SESSION sql_safe_updates = 0;
UPDATE Staff
SET position = 'Senior Analyst', salary = 35000.00
WHERE staff_id = 'S002';
SET SESSION sql_safe_updates = @previous_safe_updates;
SET @previous_safe_updates = @@SESSION.sql_safe_updates;
SET SESSION sql_safe_updates = 0;
UPDATE Staff
SET salary = salary * 1.10
WHERE position LIKE '%Analyst%';
SET SESSION sql_safe_updates = @previous_safe_updates;
SET @previous_safe_updates = @@SESSION.sql_safe_updates;
SET SESSION sql_safe_updates = 0;
UPDATE Staff
SET salary = salary * CASE
    WHEN position = 'Manager'              THEN 1.15
    WHEN position LIKE '%Analyst%'         THEN 1.10
    WHEN position LIKE '%Developer%'       THEN 1.08
    ELSE 1.05
END;
SET SESSION sql_safe_updates = @previous_safe_updates;
SET @previous_safe_updates = @@SESSION.sql_safe_updates;
SET SESSION sql_safe_updates = 0;
UPDATE Staff SET salary = 25000.00 WHERE salary IS NULL;
SET SESSION sql_safe_updates = @previous_safe_updates;
SET @previous_safe_updates = @@SESSION.sql_safe_updates;
SET SESSION sql_safe_updates = 0;
DELETE FROM Staff WHERE staff_id = 'S007';
SET SESSION sql_safe_updates = @previous_safe_updates;
SET @previous_safe_updates = @@SESSION.sql_safe_updates;
SET SESSION sql_safe_updates = 0;
DELETE FROM Staff WHERE position = 'Trainee';
SET SESSION sql_safe_updates = @previous_safe_updates;
SET @previous_safe_updates = @@SESSION.sql_safe_updates;
SET SESSION sql_safe_updates = 0;
DELETE FROM Staff
WHERE position LIKE '%Analyst%' AND salary < 30000;
SET SESSION sql_safe_updates = @previous_safe_updates;
SET @previous_safe_updates = @@SESSION.sql_safe_updates;
SET SESSION sql_safe_updates = 0;
UPDATE Staff SET is_active = 0 WHERE position LIKE '%Developer%';
SET SESSION sql_safe_updates = @previous_safe_updates;
SET @previous_safe_updates = @@SESSION.sql_safe_updates;
SET SESSION sql_safe_updates = 0;
START TRANSACTION;
UPDATE Staff SET salary = salary - 5000 WHERE staff_id = 'S001' AND salary >= 5000;
UPDATE Staff SET salary = salary + 5000 WHERE staff_id = 'S002';
COMMIT;
SET SESSION sql_safe_updates = @previous_safe_updates;
SET @previous_safe_updates = @@SESSION.sql_safe_updates;
SET SESSION sql_safe_updates = 0;
START TRANSACTION;
UPDATE Staff SET salary = salary + 1000 WHERE staff_id = 'S001';
ROLLBACK;
SET SESSION sql_safe_updates = @previous_safe_updates;
DELIMITER $$
CREATE PROCEDURE sp_batch_insert_with_rollback()
BEGIN
    DECLARE v_msg VARCHAR(255);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_msg = MESSAGE_TEXT;
        ROLLBACK;
        SELECT 'ERROR - transaction rolled back' AS status,
               v_msg AS error_message;
    END;

    START TRANSACTION;

    INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob, department_id)
    VALUES ('S020', 'Test', 'Rollback', 'Analyst', 30000.00, '1999-01-01', 'D02');

    INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob, department_id)
    VALUES ('S001', 'Duplicate', 'Key', 'Manager', 99999.00, '1999-01-01', 'D01');

    COMMIT;
    SELECT 'SUCCESS - transaction committed' AS status,
           'Both rows inserted' AS error_message;
END$$
DELIMITER ;
SET @previous_safe_updates = @@SESSION.sql_safe_updates;
SET SESSION sql_safe_updates = 0;
UPDATE Staff
SET position = 'Senior Developer',
    salary   = salary * 1.25,
    is_active = 1
WHERE staff_id = 'S002';
SET SESSION sql_safe_updates = @previous_safe_updates;
INSERT INTO Department (dept_id, dept_name, location)
VALUES ('D04', 'Support', 'Floor 1');
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob, department_id) VALUES
('S013', 'Amanda', 'King',  'Developer',  41000.00, '1990-02-14', 'D04'),
('S014', 'Chris',  'Evans', 'Analyst',    30000.00, '1991-05-09', 'D04'),
('S015', 'Tom',    'Harris','Trainee',    21000.00, '1998-12-01', 'D04');
SET @previous_safe_updates = @@SESSION.sql_safe_updates;
SET SESSION sql_safe_updates = 0;
UPDATE Staff
SET salary = salary * CASE
    WHEN position = 'Manager'          THEN 1.10
    WHEN position = 'Senior Developer' THEN 1.08
    WHEN position = 'Developer'        THEN 1.08
    WHEN position = 'Senior Analyst'   THEN 1.06
    WHEN position = 'Analyst'          THEN 1.06
    WHEN position = 'Supervisor'       THEN 1.05
    WHEN position = 'Trainee'          THEN 1.00
    ELSE 1.03
END;
DELETE FROM Staff WHERE position = 'Trainee';
SET SESSION sql_safe_updates = @previous_safe_updates;
INSERT INTO Staff (staff_id, first_name, last_name, position, salary, dob, department_id) VALUES
('S016', 'Oliver', 'Grant', 'Developer', 30000.00, '1993-06-11', 'D01'),
('S017', 'Sophia', 'Reed',  'Developer', 30000.00, '1994-09-23', 'D01');
DELIMITER $$
CREATE PROCEDURE sp_test_balance(IN p_role VARCHAR(30))
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_id VARCHAR(5);
    DECLARE v_msg VARCHAR(255);
    DECLARE cur CURSOR FOR
        SELECT staff_id FROM Staff WHERE position LIKE p_role ORDER BY staff_id;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_msg = MESSAGE_TEXT;
        ROLLBACK;
        SELECT p_role AS role_tested, 'BLOCKED - all changes rolled back' AS result,
               v_msg AS reason;
    END;

    START TRANSACTION;
    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO v_id;
        IF done THEN
            LEAVE read_loop;
        END IF;
        DELETE FROM Staff WHERE staff_id = v_id;
    END LOOP;
    CLOSE cur;
    COMMIT;

    SELECT p_role AS role_tested, 'ALL DELETED' AS result,
           'No minimum was violated' AS reason;
END$$
DELIMITER ;

-- CHALLENGE 3 - Audit Trail
SELECT COUNT(*) AS total_salary_changes_logged FROM SalaryAudit;

SELECT audit_id, staff_id, old_salary, new_salary,
       ROUND(new_salary - old_salary, 2) AS difference,
       changed_at, changed_by
FROM SalaryAudit
ORDER BY audit_id DESC
LIMIT 15;

SELECT staff_id,
       COUNT(*) AS number_of_changes,
       MIN(new_salary - old_salary) AS smallest_change,
       MAX(new_salary - old_salary) AS largest_change
FROM SalaryAudit
GROUP BY staff_id
ORDER BY staff_id;

SELECT s.staff_id,
       CONCAT(s.first_name, ' ', s.last_name) AS full_name,
       s.position, s.salary, s.is_active,
       d.dept_name
FROM Staff s
LEFT JOIN Department d ON d.dept_id = s.department_id
ORDER BY s.staff_id;

SELECT position, COUNT(*) AS staff_count,
       MIN(salary) AS min_salary,
       MAX(salary) AS max_salary,
       ROUND(AVG(salary), 2) AS avg_salary
FROM Staff
GROUP BY position
ORDER BY position;

SELECT 'Staff' AS table_name, COUNT(*) AS row_count FROM Staff
UNION ALL SELECT 'Department', COUNT(*) FROM Department
UNION ALL SELECT 'HighEarners', COUNT(*) FROM HighEarners
UNION ALL SELECT 'Product', COUNT(*) FROM Product
UNION ALL SELECT 'SalaryAudit', COUNT(*) FROM SalaryAudit
UNION ALL SELECT 'PerformanceTest', COUNT(*) FROM PerformanceTest;
