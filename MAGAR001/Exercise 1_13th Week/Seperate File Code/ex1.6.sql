USE DreamHome;

CREATE TABLE Product (
    ProductID   INT AUTO_INCREMENT PRIMARY KEY,
    Name        VARCHAR(100) NOT NULL,
    Price       DECIMAL(10,2) DEFAULT 0.00,
    Quantity    INT DEFAULT 0,
    CreatedAt   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Product (Name, Price, Quantity)
VALUES ('Laptop', 1200.00, 15);

INSERT INTO Product (Name)
VALUES ('Mouse');

SELECT * FROM Product;
