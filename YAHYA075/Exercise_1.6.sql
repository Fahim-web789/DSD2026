USE dsd2026;

-- Exercise 1.6: Insert with DEFAULT Values
-- Step 1: create the Product table with defaults
DROP TABLE IF EXISTS Product;

CREATE TABLE Product (
    ProductID   INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100)  NOT NULL,
    Price       DECIMAL(10,2) DEFAULT 0.00,
    Stock       INT           DEFAULT 0,
    Status      VARCHAR(20)   DEFAULT 'Available',
    CreatedAt   DATETIME      DEFAULT CURRENT_TIMESTAMP
);

-- Step 2a: insert WITH all optional columns
INSERT INTO Product (ProductName, Price, Stock, Status)
VALUES ('Laptop', 1200.00, 10, 'Available');

-- Step 2b: insert WITHOUT optional columns (defaults are used)
INSERT INTO Product (ProductName)
VALUES ('Mouse');

-- Step 2c: use the DEFAULT keyword explicitly
INSERT INTO Product (ProductName, Price, Stock, Status)
VALUES ('Keyboard', 45.50, DEFAULT, DEFAULT);

SELECT * FROM Product;