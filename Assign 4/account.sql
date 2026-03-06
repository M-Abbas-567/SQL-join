CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    City VARCHAR(50) NOT NULL
);
CREATE TABLE Orderss(
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderTotal DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
INSERT INTO Customers (CustomerID, Name, City) VALUES
(1, 'Ali Khan', 'Karachi'),
(2, 'Sara Ahmed', 'Lahore'),
(3, 'Bilal Raza', 'Karachi');

INSERT INTO Orderss (OrderID, CustomerID, OrderTotal) VALUES
(101, 1, 50000),
(102, 1, 75000),
(103, 2, 40000),
(104, 3, 15000),
(105, 3, 10000);
SELECT 
    c.Name AS CustomerName,
    SUM(o.OrderTotal) AS TotalSpend,
    CASE
        WHEN SUM(o.OrderTotal) > 100000 THEN 'VIP'
        ELSE 'Regular'
    END AS CustomerClass
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE c.City = 'Karachi'
GROUP BY c.CustomerID, c.Name
HAVING SUM(o.OrderTotal) > 20000
ORDER BY TotalSpend DESC;