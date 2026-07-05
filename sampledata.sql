CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(30)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(30),
    Price DECIMAL(10,2)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    ProductID INT,
    Quantity INT,
    OrderDate DATE,
    FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY(ProductID) REFERENCES Products(ProductID)
);

INSERT INTO Customers VALUES
(1,'Rahul','Hyderabad'),
(2,'Priya','Chennai'),
(3,'Amit','Delhi'),
(4,'Sneha','Mumbai'),
(5,'Kiran','Bangalore');

INSERT INTO Products VALUES
(101,'Laptop','Electronics',55000),
(102,'Phone','Electronics',25000),
(103,'Shoes','Fashion',3000),
(104,'Watch','Accessories',4500),
(105,'Bag','Fashion',2000);

INSERT INTO Orders VALUES
(1001,1,101,1,'2026-06-01'),
(1002,2,102,2,'2026-06-02'),
(1003,3,103,3,'2026-06-03'),
(1004,1,104,2,'2026-06-04'),
(1005,4,105,5,'2026-06-05'),
(1006,5,101,1,'2026-06-06');


CREATE VIEW Sales_Report AS
SELECT
Customers.CustomerName,
Products.ProductName,
Orders.Quantity,
Products.Price,
Orders.Quantity*Products.Price AS Total
FROM Orders
JOIN Customers
ON Orders.CustomerID=Customers.CustomerID

JOIN Products
ON Orders.ProductID=Products.ProductID;


CREATE INDEX idx_customer
ON Orders(CustomerID);