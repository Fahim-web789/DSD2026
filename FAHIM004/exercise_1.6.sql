USE studentdb;

TRUNCATE TABLE Product; -- delete all old rows

CREATE TABLE IF NOT EXISTS Product (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50) DEFAULT 'General',
    Price DECIMAL(10,2) DEFAULT 0.00,
    Stock INT DEFAULT 0
);

INSERT INTO Product (ProductID, ProductName, Category, Price, Stock)
VALUES (1, 'Laptop', 'Electronics', 799.99, 15);

INSERT INTO Product (ProductID, ProductName)
VALUES (2, 'Notebook');

INSERT INTO Product (ProductID, ProductName, Category, Price, Stock)
VALUES (3, 'Pen', DEFAULT, 2.50, DEFAULT);

INSERT INTO Product (ProductID, ProductName, Price)
VALUES (4, 'Mouse', 19.99);

SELECT * FROM Product;
