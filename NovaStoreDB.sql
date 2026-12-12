-- NovaStoreDB
-- E-Ticaret Veritabani Projesi
-- Gelistiren: Tuana Cakar

IF DB_ID('NovaStoreDB') IS NULL
    CREATE DATABASE NovaStoreDB;
GO

USE NovaStoreDB;
GO

CREATE TABLE Categories (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL
);

CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL,
    CategoryID INT,
    FOREIGN KEY (CategoryID)
        REFERENCES Categories(CategoryID)
);

CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Phone VARCHAR(20)
);

CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATETIME DEFAULT GETDATE(),
    Status VARCHAR(30) NOT NULL,
    FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
);

CREATE TABLE OrderDetails (
    OrderDetailID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID)
        REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID)
        REFERENCES Products(ProductID)
);
GO-- Kategori verileri

INSERT INTO Categories (CategoryName)
VALUES
('Elektronik'),
('Giyim'),
('Kozmetik'),
('Aksesuar'),
('Ev ve Yasam');

-- Urun verileri

INSERT INTO Products (ProductName, Price, Stock, CategoryID)
VALUES
('Laptop', 35000, 15, 1),
('Kulaklik', 2500, 30, 1),
('Tisort', 750, 50, 2),
('Mont', 2800, 20, 2),
('Parfum', 1800, 25, 3),
('Nemlendirici', 650, 40, 3),
('Kolye', 950, 35, 4),
('Saat', 3500, 15, 4),
('Masa Lambasi', 1200, 20, 5),
('Kupa', 350, 60, 5);

-- Musteri verileri

INSERT INTO Customers (FirstName, LastName, Email)
VALUES
('Elif', 'Yilmaz', 'elif@example.com'),
('Zeynep', 'Kaya', 'zeynep@example.com'),
('Mert', 'Demir', 'mert@example.com'),
('Ece', 'Aydin', 'ece@example.com'),
('Burak', 'Celik', 'burak@example.com');

GO-- Siparis verileri

INSERT INTO Orders (CustomerID, OrderDate, Status)
VALUES
(1, '2026-12-01', 'Teslim Edildi'),
(2, '2026-12-03', 'Kargoda'),
(3, '2026-12-05', 'Hazirlaniyor'),
(4, '2026-12-08', 'Teslim Edildi'),
(5, '2026-12-10', 'Beklemede'),
(1, '2026-12-11', 'Hazirlaniyor'),
(3, '2026-12-11', 'Kargoda'),
(5, '2026-12-12', 'Beklemede');

-- Siparis detaylari

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1, 1, 1, 35000),
(1, 2, 2, 2500),
(2, 3, 1, 750),
(2, 4, 2, 2800),
(3, 5, 1, 1800),
(3, 6, 2, 650),
(4, 7, 1, 950),
(4, 8, 1, 3500),
(5, 9, 2, 1200),
(5, 10, 1, 350),
(6, 2, 1, 2500),
(6, 7, 2, 950),
(7, 3, 2, 750),
(7, 6, 1, 650),
(8, 9, 1, 1200),
(8, 10, 3, 350);

GO-- 1. Urun listesi

SELECT ProductName, Price, Stock
FROM Products;

-- 2. Musteri ve siparis bilgileri

SELECT c.FirstName, c.LastName,
       o.OrderDate, o.Status
FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID;

-- 3. Kategori analizi

SELECT c.CategoryName,
       COUNT(p.ProductID) AS ProductCount
FROM Categories c
LEFT JOIN Products p
ON c.CategoryID = p.CategoryID
GROUP BY c.CategoryName;

-- 4. Siparis tutarlari

SELECT OrderID,
       SUM(Quantity * UnitPrice) AS TotalAmount
FROM OrderDetails
GROUP BY OrderID;

-- 5. Urun satis analizi

SELECT p.ProductName,
       SUM(od.Quantity) AS TotalSold
FROM Products p
INNER JOIN OrderDetails od
ON p.ProductID = od.ProductID
GROUP BY p.ProductName
ORDER BY TotalSold DESC;

GO-- 6. Siparis ozeti VIEW

CREATE VIEW vw_SiparisOzet AS
SELECT
    o.OrderID,
    c.FirstName,
    c.LastName,
    o.OrderDate,
    o.Status,
    SUM(od.Quantity * od.UnitPrice) AS TotalAmount
FROM Orders o
INNER JOIN Customers c
ON o.CustomerID = c.CustomerID
INNER JOIN OrderDetails od
ON o.OrderID = od.OrderID
GROUP BY
    o.OrderID,
    c.FirstName,
    c.LastName,
    o.OrderDate,
    o.Status;
GO

-- VIEW sorgulama

SELECT * FROM vw_SiparisOzet;
GO