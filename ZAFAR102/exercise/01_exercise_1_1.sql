-- EXERCISE 1.1 - Insert a Single Record
-- Run the whole tab. Each run rebuilds only this exercise's practice tables.
CREATE DATABASE IF NOT EXISTS sql_practice_7ffa9ac1_01 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sql_practice_7ffa9ac1_01;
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

-- EXERCISE 1.1 - Insert a Single Record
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

SELECT staff_id, first_name, last_name, position, salary, dob
FROM Staff WHERE staff_id = 'S001';
