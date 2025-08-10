CREATE DATABASE Ecommerce_SQL_Data;
USE Ecommerce_SQL_Data;
-- Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    Address VARCHAR(255),
    City VARCHAR(50),
    Country VARCHAR(50)
);

-- Products Table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);

-- Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- OrderDetails Table
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    Price DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Payments Table
CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    PaymentDate DATE,
    PaymentMethod VARCHAR(50),
    Amount DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);
INSERT INTO Customers (FirstName, LastName, Email, Phone, Address, City, Country) VALUES
('John', 'Doe', 'john@example.com', '9876543210', '123 Main St', 'New York', 'USA'),
('Jane', 'Smith', 'jane@example.com', '8765432109', '456 Oak St', 'London', 'UK'),
('Raj', 'Kumar', 'raj@example.com', '7654321098', '789 Pine St', 'Chennai', 'India'),
('Emily', 'Clark', 'emily@example.com', '6543210987', '321 Cedar St', 'Sydney', 'Australia');
INSERT INTO Products (ProductName, Category, Price, Stock) VALUES
('Laptop', 'Electronics', 75000.00, 20),
('Smartphone', 'Electronics', 35000.00, 50),
('Headphones', 'Accessories', 2500.00, 100),
('Office Chair', 'Furniture', 12000.00, 15),
('Desk Lamp', 'Home Decor', 1500.00, 40);
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, '2025-08-01', 77500.00),
(2, '2025-08-02', 37500.00),
(3, '2025-08-03', 2700.00),
(4, '2025-08-04', 13500.00);
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, Price) VALUES
(1, 1, 1, 75000.00),
(1, 3, 1, 2500.00),
(2, 2, 1, 35000.00),
(2, 5, 1, 1500.00),
(3, 3, 1, 2500.00),
(4, 4, 1, 12000.00),
(4, 5, 1, 1500.00);
INSERT INTO Payments (OrderID, PaymentDate, PaymentMethod, Amount) VALUES
(1, '2025-08-01', 'Credit Card', 77500.00),
(2, '2025-08-02', 'PayPal', 37500.00),
(3, '2025-08-03', 'UPI', 2700.00),
(4, '2025-08-04', 'Debit Card', 13500.00);
-- 1. Select customers from India
SELECT * 
FROM Customers
WHERE Country = 'India';

-- 2. Order products by price (highest first)
SELECT * 
FROM Products
ORDER BY Price DESC;

-- 3. Group orders by customer and total spent
SELECT CustomerID, SUM(TotalAmount) AS TotalSpent
FROM Orders
GROUP BY CustomerID;
-- INNER JOIN: Orders with Customer Names
SELECT o.OrderID, CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName, o.TotalAmount
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID;

-- LEFT JOIN: All customers and their orders (even if no orders)
SELECT CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName, o.OrderID, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- RIGHT JOIN: All orders and their customers
SELECT CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName, o.OrderID, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;
-- Customers who spent more than 50,000
SELECT CONCAT(FirstName, ' ', LastName) AS CustomerName
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    GROUP BY CustomerID
    HAVING SUM(TotalAmount) > 50000
);
-- Total revenue from all orders
SELECT SUM(TotalAmount) AS TotalRevenue
FROM Orders;

-- Average product price
SELECT AVG(Price) AS AvgProductPrice
FROM Products;

-- Highest order value
SELECT MAX(TotalAmount) AS HighestOrderValue
FROM Orders;
CREATE VIEW CustomerSpending AS
SELECT CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName, SUM(o.TotalAmount) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY CustomerName;

-- View usage
SELECT * FROM CustomerSpending;
-- Index for faster customer searches in Orders
CREATE INDEX idx_orders_customerid ON Orders(CustomerID);

-- Index for faster category filtering in Products
CREATE INDEX idx_products_category ON Products(Category);

-- Index for payment method filtering
CREATE INDEX idx_payments_method ON Payments(PaymentMethod);
