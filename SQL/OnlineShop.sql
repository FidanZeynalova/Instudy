IF DB_ID(N'OnlineShop') IS NOT NULL
BEGIN
    ALTER DATABASE OnlineShop SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE OnlineShop;
END
GO

CREATE DATABASE OnlineShop;
GO

USE OnlineShop;
GO



CREATE TABLE Cities (
    CityID   INT          NOT NULL PRIMARY KEY,
    CityName NVARCHAR(50) NOT NULL
);

CREATE TABLE Categories (
    CategoryID   INT          NOT NULL PRIMARY KEY,
    CategoryName NVARCHAR(50) NOT NULL
);

CREATE TABLE Customers (
    CustomerID   INT           NOT NULL PRIMARY KEY,
    FullName     NVARCHAR(100) NOT NULL,
    CityID       INT           NULL,
    RegisterDate DATE          NOT NULL,
    CONSTRAINT FK_Customers_Cities FOREIGN KEY (CityID) REFERENCES Cities(CityID)
);

CREATE TABLE Products (
    ProductID   INT            NOT NULL PRIMARY KEY,
    ProductName NVARCHAR(100)  NOT NULL,
    CategoryID  INT            NOT NULL,
    Price       DECIMAL(10,2)  NOT NULL,
    Stock       INT            NOT NULL,
    CONSTRAINT FK_Products_Categories FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

CREATE TABLE Orders (
    OrderID    INT          NOT NULL PRIMARY KEY,
    CustomerID INT          NOT NULL,
    OrderDate  DATE         NOT NULL,
    Status     NVARCHAR(20) NOT NULL,
    CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE OrderItems (
    OrderItemID INT           NOT NULL PRIMARY KEY,
    OrderID     INT           NOT NULL,
    ProductID   INT           NOT NULL,
    Quantity    INT           NOT NULL,
    UnitPrice   DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_OrderItems_Orders   FOREIGN KEY (OrderID)   REFERENCES Orders(OrderID),
    CONSTRAINT FK_OrderItems_Products FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
GO


INSERT INTO Cities (CityID, CityName) VALUES
(1, N'Bakı'), (2, N'Gəncə'), (3, N'Sumqayıt'), (4, N'Mingəçevir');

INSERT INTO Categories (CategoryID, CategoryName) VALUES
(1, N'Elektronika'), (2, N'Geyim'), (3, N'Ev əşyaları'),
(4, N'Kitablar'), (5, N'Oyuncaqlar');

INSERT INTO Customers (CustomerID, FullName, CityID, RegisterDate) VALUES
(1, N'Aysel Məmmədova', 1, '2024-01-15'),
(2, N'Elvin Həsənov', 1, '2024-02-10'),
(3, N'Leyla Quliyeva', 2, '2024-03-05'),
(4, N'Rəşad Əliyev', 3, '2024-03-20'),
(5, N'Nigar İsmayılova', 1, '2024-05-12'),
(6, N'Tural Cəfərov', 2, '2024-06-01'),
(7, N'Səbinə Hüseynova', 3, '2024-07-18'),
(8, N'Kamran Bayramov', NULL, '2024-08-25');

INSERT INTO Products (ProductID, ProductName, CategoryID, Price, Stock) VALUES
(1, N'Smartfon X1', 1, 899.00, 25),
(2, N'Noutbuk Pro 15', 1, 1899.00, 10),
(3, N'Qulaqlıq Air', 1, 149.00, 60),
(4, N'Kişi gödəkçəsi', 2, 120.00, 40),
(5, N'Qadın çantası', 2, 85.00, 30),
(6, N'Krossovka Run', 2, 110.00, 0),
(7, N'Qəhvə maşını', 3, 249.00, 15),
(8, N'Tozsoran', 3, 320.00, 8),
(9, N'SQL öyrənirik', 4, 25.00, 100),
(10, N'Python əsasları', 4, 30.00, 80);

INSERT INTO Orders (OrderID, CustomerID, OrderDate, Status) VALUES
(1, 1, '2025-01-10', N'Tamamlandı'),
(2, 1, '2025-02-14', N'Tamamlandı'),
(3, 2, '2025-02-20', N'Tamamlandı'),
(4, 3, '2025-03-05', N'Ləğv edildi'),
(5, 3, '2025-03-18', N'Tamamlandı'),
(6, 4, '2025-04-02', N'Gözləyir'),
(7, 5, '2025-04-15', N'Tamamlandı'),
(8, 5, '2025-05-03', N'Tamamlandı'),
(9, 6, '2025-05-20', N'Tamamlandı'),
(10, 1, '2025-06-11', N'Gözləyir');

INSERT INTO OrderItems (OrderItemID, OrderID, ProductID, Quantity, UnitPrice) VALUES
(1, 1, 1, 1, 899.00),
(2, 1, 3, 2, 149.00),
(3, 2, 9, 3, 25.00),
(4, 3, 2, 1, 1899.00),
(5, 3, 3, 1, 149.00),
(6, 4, 7, 1, 249.00),
(7, 5, 4, 1, 120.00),
(8, 5, 5, 2, 85.00),
(9, 6, 8, 1, 320.00),
(10, 7, 1, 1, 899.00),
(11, 7, 7, 1, 249.00),
(12, 8, 3, 1, 149.00),
(13, 9, 4, 2, 120.00),
(14, 9, 3, 1, 149.00),
(15, 10, 2, 1, 1899.00);
GO

-- Yoxlama
SELECT 'Cities' AS Cedvel, COUNT(*) AS Say FROM Cities
UNION ALL SELECT 'Categories', COUNT(*) FROM Categories
UNION ALL SELECT 'Customers', COUNT(*) FROM Customers
UNION ALL SELECT 'Products', COUNT(*) FROM Products
UNION ALL SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL SELECT 'OrderItems', COUNT(*) FROM OrderItems;
GO


--Suallar
--1.Kitabların adını və müəllifini göstərin. Sütun başlıqları Kitab və Müəllif olsun.
--2.Cədvəldə hansı janrlar var? Hər janr nəticədə yalnız bir dəfə görünsün.
--3.Cədvəldə hansı müəlliflərin kitabı var? Hər müəllif nəticədə yalnız bir dəfə görünsün.
--4.Hər kitabın adını və anbardakı ümumi dəyərini (qiymət vurulsun stokla) StockValue başlığı ilə göstərin.
--5.Qiyməti 20 manatdan baha olan kitabların adını və qiymətini göstərin.
--6.1950-ci ildən əvvəl nəşr olunmuş kitabların adını və nəşr ilini göstərin.
