--INNER, LEFT, RIGHT və FULL OUTER JOIN 
USE MYFirstDB;

DROP TABLE IF EXISTS Customers;
GO
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FullName NVARCHAR(60),
    City NVARCHAR(30),
    Phone NVARCHAR(20),
    Email NVARCHAR(60),
    RegisterDate DATE
);
GO
INSERT INTO Customers VALUES
    (1, N'Əli Məmmədov', N'Bakı', N'0501234567', N'ali@mail.az', N'2024-03-12'),
    (2, N'Leyla Həsənova', N'Gəncə', N'0512345678', N'leyla@mail.az', N'2024-05-20'),
    (3, N'Rəşad Quliyev', N'Bakı', NULL, N'rashad@gmail.com', N'2024-07-02'),
    (4, N'Nigar Əliyeva', N'Sumqayıt', N'0553456789', NULL, N'2024-09-15'),
    (5, N'Tural Rəhimov', N'Bakı', N'0704567890', N'tural@mail.az', N'2025-01-10'),
    (6, N'Aysel Cəfərova', N'Şəki', NULL, NULL, N'2025-02-18'),
    (7, N'Murad İsmayılov', N'Gəncə', N'0505678901', N'murad@firma.az', N'2025-03-25'),
    (8, N'Səbinə Hüseynova', N'Lənkəran', N'0516789012', N'sabina@gmail.com', N'2025-06-30'),
    (9, N'Elçin Bayramov', N'Bakı', N'0777890123', N'elchin@mail.az', N'2025-08-14'),
    (10, N'Günel Abbasova', N'Sumqayıt', NULL, N'gunel@gmail.com', N'2025-11-05');
GO
 
DROP TABLE IF EXISTS Orders;
GO
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    ProductID INT,
    Quantity INT,
    OrderDate DATE,
    Status NVARCHAR(20)
);
GO
INSERT INTO Orders VALUES
    (101, 1, 1, 1, N'2026-01-05', N'Çatdırıldı'),
    (102, 1, 2, 2, N'2026-01-05', N'Çatdırıldı'),
    (103, 2, 3, 1, N'2026-01-12', N'Çatdırıldı'),
    (104, 3, 5, 4, N'2026-01-20', N'Gözləyir'),
    (105, 3, 4, 2, N'2026-02-02', N'Çatdırıldı'),
    (106, 4, 6, 1, N'2026-02-10', N'Ləğv'),
    (107, 5, 1, 1, N'2026-02-14', N'Çatdırıldı'),
    (108, 5, 8, 2, N'2026-02-20', N'Çatdırıldı'),
    (109, 7, 2, 1, N'2026-03-03', N'Gözləyir'),
    (110, 7, 5, 3, N'2026-03-08', N'Çatdırıldı'),
    (111, 8, 8, 1, N'2026-03-15', N'Çatdırıldı'),
    (112, 9, 7, 1, N'2026-03-22', N'Ləğv'),
    (113, 9, 4, 2, N'2026-04-01', N'Çatdırıldı'),
    (114, 1, 6, 1, N'2026-04-07', N'Çatdırıldı'),
    (115, 2, 9, 3, N'2026-04-14', N'Gözləyir'),
    (116, 4, 3, 1, N'2026-04-18', N'Çatdırıldı'),
    (117, 8, 2, 2, N'2026-04-25', N'Çatdırıldı'),
    (118, 5, 5, 5, N'2026-05-02', N'Çatdırıldı');
GO
SELECT * FROM Orders
DROP TABLE IF EXISTS Products;
GO
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName NVARCHAR(50),
    Category NVARCHAR(30),
    Price DECIMAL(10,2),
    Stock INT
);
GO
INSERT INTO Products VALUES
    (1, N'Noutbuk', N'Kompüter', 1500.00, 25),
    (2, N'Qulaqlıq', N'Aksesuar', 120.00, 80),
    (3, N'Planşet', N'Mobil', 900.00, 30),
    (4, N'Klaviatura', N'Aksesuar', 60.00, 120),
    (5, N'Mouse', N'Aksesuar', 30.00, 200),
    (6, N'Monitor', N'Kompüter', 450.00, 40),
    (7, N'Printer', N'Kompüter', 380.00, 15),
    (8, N'Telefon', N'Mobil', 1100.00, 50),
    (9, N'Veb-kamera', N'Aksesuar', 85.00, 0),
    (10, N'Flash kart', N'Aksesuar', 25.00, 300),
    (11, N'Router', N'Şəbəkə', 95.00, 60),
    (12, N'Powerbank', N'Mobil', 70.00, 90);
GO

--Praktika
--1.	Hər sifarişin nömrəsini və sifariş verən müştərinin adını göstərin.
SELECT o.OrderID,c.FullName 
FROM Orders o
LEFT JOIN Customers c ON c.CustomerID = o.CustomerID;
--2.	Hər sifarişin nömrəsini, sifariş edilən məhsulun adını və miqdarını göstərin.
SELECT o.OrderID,p.ProductName,o.Quantity FROM Orders o
INNER JOIN Products p
        ON o.ProductID = p.ProductID;
--3.	Bütün müştərilərin adını və sifariş nömrələrini göstərin. Sifariş verməyən müştərilər də siyahıda görünsün.
SELECT c.FullName,o.OrderID FROM Orders o
FULL OUTER JOIN Customers c ON o.CustomerID = c.CustomerID; 
--4.	Heç sifariş verməyən müştəriləri tapın.
SELECT c.FullName, o.OrderID FROM  Customers c
LEFT JOIN Orders o ON o.CustomerID = c.CustomerID
WHERE o.OrderID IS NULL;
--5.	Heç vaxt sifariş edilməyən məhsulları tapın.
SELECT p.ProductID,p.ProductName,o.OrderID FROM Products p
LEFT JOIN Orders o ON o.ProductID = p.ProductID
WHERE o.OrderID IS NULL;
--6.	Hər müştərinin sifariş sayını göstərin. Sifariş verməyən müştərilər üçün 0 görünsün.
SELECT c.FullName,SUM(ISNULL(o.Quantity,0)) AS SumQuantity FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.FullName;

SELECT c.FullName, COUNT(o.OrderID) AS OrderCount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.FullName;

--7.	Bakı şəhərindən olan müştərilərin sifarişlərini göstərin. Sütunlar: FullName, OrderID, OrderDate.
SELECT c.FullName,o.OrderID,o.OrderDate FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE c.City = N'Bakı';
--8.	Statusu Çatdırıldı olan sifarişlərin nömrəsini və məhsulunun adını göstərin.
SELECT o.OrderID,p.ProductName,o.Status FROM Products p
INNER JOIN Orders o ON o.ProductID = p.ProductID
WHERE o.Status = N'Çatdırıldı';
--9.	Hər şəhər üzrə sifarişlərin sayını göstərin.
SELECT c.City,Sum(ISNULL(o.Quantity,0)) AS SumQuantity FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.City;

SELECT c.City, COUNT(o.OrderID) AS OrderCount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.City;

--10.	Hər müştərini hər məhsulla cütləşdirin (bütün mümkün kombinasiyalar). FullName və ProductName göstərilsin.
SELECT c.FullName,p.ProductName FROM Customers c
CROSS JOIN Products p;
SELECT COUNT(*) FROM Customers c CROSS JOIN Products p;

--HOME TASK
--1.	Hər sifarişdə məhsulun adını və sifariş tarixini göstərin.
SELECT o.OrderID,p.ProductName,o.OrderDate FROM Orders o
JOIN Products p ON p.ProductID = o.ProductID;
--2.	Hər sifariş üçün müştərinin adını, sifariş tarixini və miqdarı göstərin.
SELECT c.FullName,o.OrderDate,o.Quantity FROM Orders o
JOIN Customers c ON c.CustomerID = o.CustomerID;
--3.	Bütün məhsulların adını və sifariş nömrələrini göstərin. Heç sifariş edilməyən məhsullar da görünsün.
SELECT p.ProductName,o.OrderID FROM Products p
LEFT JOIN Orders o ON p.ProductID = o.ProductID;
--4.	Bütün müştərilər (sifariş verməyənlər də) görünsün. Amma sorğuda FROM-dan sonra əvvəlcə Orders, sonra Customers yazılsın. FullName və OrderID göstərin.
SELECT c.FullName,o.OrderID FROM Orders o
RIGHT JOIN Customers c ON c.CustomerID = o.CustomerID;

SELECT c.FullName,o.OrderID FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;

--5.	Həm sifariş verməyən müştərilər, həm də müştərisi tapılmayan sifarişlər (varsa) bir nəticədə görünsün. Sütunlar: FullName, OrderID.
SELECT c.FullName,o.OrderID FROM Customers c
FULL OUTER JOIN Orders o ON c.CustomerID = o.CustomerID;
--6.	Hər məhsul üzrə sifariş sayını göstərin. Heç sifariş edilməyən məhsullar üçün 0 görünsün.
SELECT p.ProductName,COUNT(o.OrderID) AS CountOrders FROM Products p
LEFT JOIN Orders o ON p.ProductID = o.ProductID
GROUP BY p.ProductName;
--7.	Hər məhsul üzrə sifariş edilən ümumi miqdarı göstərin (yalnız sifariş edilmiş məhsullar).
SELECT p.ProductName,SUM(ISNULL(o.Quantity,0)) AS SumQuantity FROM Orders o
JOIN  Products p ON p.ProductID = o.ProductID
GROUP BY p.ProductName;
--8.	Gəncə şəhərindən olan müştərilərin sifarişlərini göstərin. Sütunlar: FullName, OrderID, Status.
SELECT c.FullName,c.City,o.OrderID,o.Status FROM Orders o
JOIN Customers c ON c.CustomerID = o.CustomerID
WHERE c.City = N'Gəncə'
--9.	Sifariş sayı 2-dən çox olan müştərilərin adını və sifariş sayını göstərin.
SELECT c.FullName,c.City,COUNT(o.OrderID) CountOrder FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID,c.FullName,c.City
HAVING COUNT(o.OrderID) > 2
--10.	Hər sifariş üçün məbləği (miqdar vurulsun qiymətə) hesablayın. Sütunlar: OrderID, ProductName, Amount.
SELECT o.OrderID,p.ProductName,p.Price * o.Quantity AS Amount FROM Products p
JOIN Orders o ON p.ProductID = o.ProductID