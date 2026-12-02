USE studentdb;

-- Method1: INSERT IGNORE: skip duplicate row, no error message
INSERT IGNORE INTO Product (ProductID, ProductName, Category, Price, Stock)
VALUES (1, 'Laptop', 'Electronics', 850.00, 22);

-- Method2: ON DUPLICATE KEY UPDATE: update old row when primary key duplicate
INSERT INTO Product (ProductID, ProductName, Category, Price, Stock)
VALUES (1, 'Laptop', 'Electronics', 850.00, 22)
ON DUPLICATE KEY UPDATE
    Price = VALUES(Price),
    Stock = VALUES(Stock);

-- Insert brand‑new product ID5
INSERT IGNORE INTO Product (ProductID, ProductName, Category, Price, Stock)
VALUES (5, 'Keyboard', 'Accessories', 45.00, 30);

SELECT * FROM Product;
