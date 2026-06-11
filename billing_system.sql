CREATE DATABASE BillingDB;
USE BillingDB;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Phone VARCHAR(15)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    Stock INT
);

CREATE TABLE Bills (
    BillID INT PRIMARY KEY,
    CustomerID INT,
    BillDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE BillItems (
    ItemID INT PRIMARY KEY,
    BillID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (BillID) REFERENCES Bills(BillID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO Customers VALUES
(1,'Swetha','9876543210');

INSERT INTO Products VALUES
(101,'Shampoo',250,50),
(102,'Soap',40,100);

INSERT INTO Bills VALUES
(1001,1,'2026-06-11',330);

INSERT INTO BillItems VALUES
(1,1001,101,1),
(2,1001,102,2);

CREATE TRIGGER UpdateStock
ON BillItems
AFTER INSERT
AS
UPDATE Products
SET Stock = Stock - 1
WHERE ProductID IN (SELECT ProductID FROM inserted);

SELECT * FROM Products;