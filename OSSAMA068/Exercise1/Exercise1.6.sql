-- ---------- 1.6 DEFAULT values (WITHOUT and WITH optional columns) ----------
CREATE TABLE Product (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) DEFAULT 0.00,
    Category VARCHAR(50) DEFAULT 'General',
    Stock INT DEFAULT 0
);

-- without optional columns (defaults are used)
INSERT INTO Product (ProductName) VALUES ('Keyboard');

-- with optional columns specified
INSERT INTO Product (ProductName, Price, Category, Stock)
VALUES ('Laptop', 899.99, 'Electronics', 10),
       ('Mouse', 19.99, 'Accessories', 50);

-- >>> SCREENSHOT: exercise_product.png
SELECT * FROM Product;