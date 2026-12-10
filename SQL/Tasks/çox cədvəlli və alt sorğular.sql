--Çoxcədvəlli sorğular və alt sorğular
USE SecondDB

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
 
DROP TABLE IF EXISTS Employees;
GO
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FullName NVARCHAR(60),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    Bonus DECIMAL(10,2),
    HireDate DATE,
    ManagerID INT
);
GO
INSERT INTO Employees VALUES
    (1, N'Kamran Əliyev', 1, 3200.00, 400.00, N'2019-04-01', NULL),
    (2, N'Vüsal Hacıyev', 2, 2800.00, 350.00, N'2019-09-15', 1),
    (3, N'Sevinc Nəbiyeva', 1, 2200.00, NULL, N'2021-01-11', 1),
    (4, N'Orxan Məmmədli', 3, 2600.00, 250.00, N'2020-06-01', 1),
    (5, N'Nərmin Qurbanova', 2, 1800.00, 150.00, N'2022-03-14', 2),
    (6, N'Cavid Əsgərov', 4, 1700.00, NULL, N'2022-08-22', 1),
    (7, N'Ülviyyə Rzayeva', 1, 2200.00, 200.00, N'2023-02-06', 3),
    (8, N'Rauf Səfərov', 2, 1800.00, NULL, N'2023-05-30', 2),
    (9, N'Zaur Mustafayev', 3, 1900.00, 100.00, N'2023-10-09', 4),
    (10, N'Aynur Quliyeva', 2, 1600.00, 0.00, N'2024-01-15', 2),
    (11, N'Fərid Nəsirov', 1, 2400.00, 300.00, N'2024-04-22', 3),
    (12, N'Samirə Qasımova', 4, 1500.00, NULL, N'2025-02-03', 6);
GO


--Praktika
--1.	Hər sifarişin nömrəsini, müştərinin adını və məhsulun adını bir cədvəldə göstərin.
SELECT o.OrderID,c.FullName,p.ProductName FROM Orders o
INNER JOIN Customers c ON c.CustomerID = o.CustomerID
INNER JOIN Products p ON p.ProductID = o.ProductID
ORDER BY OrderID;
--2.	Əvvəlki sorğuya hər sifarişin məbləğini (miqdar vurulsun qiymətə) də əlavə edin. Sütun adı Amount olsun.
SELECT o.OrderID,c.FullName,p.ProductName,o.Quantity * p.Price AS Amount FROM Orders o
INNER JOIN Customers c ON c.CustomerID = o.CustomerID
INNER JOIN Products p ON p.ProductID = o.ProductID
ORDER BY OrderID;
--3.	Hər müştərinin sifarişlərə xərclədiyi ümumi məbləği göstərin. Sütunlar: FullName və TotalSpent.
SELECT c.FullName,SUM(o.Quantity * p.Price) AS TotalSpent FROM Orders o
LEFT JOIN Customers c ON c.CustomerID = o.CustomerID
INNER JOIN Products p ON p.ProductID = o.ProductID
GROUP BY c.CustomerID,c.FullName;
--4.	Hər işçinin adını və rəhbərinin adını göstərin. Rəhbəri olmayan işçi də siyahıda olsun.
SELECT e.FullName AS Employee,m.FullName AS Manager FROM Employees e
LEFT JOIN Employees m ON e.ManagerID = m.EmployeeID
ORDER BY e.EmployeeID;
--5.	Qiyməti bütün məhsulların orta qiymətindən yüksək olan məhsulları göstərin.
SELECT ProductName,Price FROM Products 
WHERE Price > (SELECT AVG(Price) FROM Products)
ORDER BY Price DESC;
--6.	Ən azı bir sifariş vermiş müştərilərin adlarını göstərin.
SELECT c.FullName,COUNT(o.OrderID) AS CountOrder FROM Customers c
LEFT JOIN Orders o ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerID,c.FullName
HAVING COUNT(o.OrderID) >= 1

SELECT FullName FROM Customers 
WHERE CustomerID IN (SELECT CustomerID FROM Orders);
--7.	Heç sifariş verməyən müştəriləri alt sorğu ilə tapın.
SELECT c.FullName FROM Customers c
WHERE NOT EXISTS (SELECT 1 FROM Orders o WHERE o.CustomerID = c.CustomerID);
--8.	Ləğv edilmiş (statusu Ləğv) sifarişi olan müştərilərin adlarını göstərin.
SELECT c.FullName FROM Customers c
WHERE EXISTS(SELECT 1 FROM Orders o WHERE o.CustomerID = c.CustomerID AND o.Status = N'Ləğv'); 

SELECT FullName FROM Customers
WHERE CustomerID IN (SELECT CustomerID FROM Orders WHERE Status = N'Ləğv')
--9.	Əvvəlcə hər müştərinin sifariş sayını hesablayın. Sonra sifariş sayı 2-dən çox olan müştərilərin adını və sifariş sayını göstərin.
SELECT c.FullName,COUNT(o.OrderID) AS CountOrder FROM Customers c
LEFT JOIN Orders o ON o.CustomerID = c.CustomerID
GROUP BY c.FullName
HAVING COUNT(o.OrderID) > 2;
--10.	Maaşı bütün işçilərin orta maaşından çox olan işçiləri göstərin.
SELECT FullName,Salary FROM Employees 
WHERE Salary > (SELECT AVG(Salary) FROM Employees)
ORDER BY Salary DESC;

--HOME TASKS
--1.	Çatdırılmış sifarişlər üçün müştərinin adını, sifariş tarixini və məhsulun adını göstərin.
SELECT c.FullName,o.OrderDate,p.ProductName FROM Orders o
INNER JOIN Customers c ON c.CustomerID = o.CustomerID
INNER JOIN Products p ON p.ProductID = o.ProductID
WHERE o.Status = N'Çatdırıldı'
ORDER BY c.FullName;
--2.	Hər məhsul kateqoriyası üzrə sifariş edilən ümumi miqdarı göstərin.
SELECT p.Category,p.ProductName,SUM(o.Quantity) AS SumOrderQuantity FROM Orders o
INNER JOIN Products p ON p.ProductID = o.ProductID
GROUP BY p.Category,p.ProductName;
--3.	Hər şəhər üzrə sifarişlərin ümumi məbləğini göstərin. Sütunlar: City və Revenue.
SELECT c.City, SUM(o.Quantity * p.Price) AS Revenue FROM Orders o
INNER JOIN Customers c ON c.CustomerID = o.CustomerID
INNER JOIN Products p ON p.ProductID = o.ProductID
GROUP BY c.City;
--4.	Rəhbəri Kamran Əliyev olan işçilərin adlarını göstərin.
SELECT e.FullName AS Employee,m.FullName AS Manager FROM Employees e
LEFT JOIN Employees m ON e.ManagerID = m.EmployeeID
WHERE e.ManagerID = 1;
--5.	Ən bahalı məhsulun adını və qiymətini tapın.
SELECT ProductName,Price FROM Products 
WHERE  Price = (SELECT MAX(Price) FROM Products)
ORDER BY ProductName;
--6.	Ən son tarixdə edilmiş sifarişi göstərin.
SELECT p.ProductName,o.OrderDate FROM Orders o
INNER JOIN Products p ON p.ProductID = o.ProductID
WHERE o.OrderDate = (SELECT MAX(OrderDate) FROM Orders)
ORDER BY p.ProductName;
--7.	Qiyməti 1000-dən çox olan məhsulların sifarişlərini göstərin. Sütunlar: OrderID, ProductID.
SELECT o.OrderID,p.ProductID,p.ProductName FROM Orders o
INNER JOIN Products p ON p.ProductID = o.ProductID
WHERE p.Price > 1000;
--8.	Heç sifariş edilməyən məhsulları alt sorğu ilə tapın.
SELECT p.ProductName FROM Products p
WHERE NOT EXISTS (SELECT 1 FROM Orders o WHERE p.ProductID = o.ProductID);
--9.	Hər işçinin maaşının öz şöbəsinin orta maaşından nə qədər fərqləndiyini göstərin. Sütunlar: FullName, Salary, AvgSalary və Diff (maaş çıxılsın orta maaş).
WITH DeptAvg AS (
    SELECT DepartmentID, AVG(Salary) AS AvgSalary
    FROM Employees
    GROUP BY DepartmentID
)
SELECT e.FullName,
       e.Salary,
       d.AvgSalary,
       e.Salary - d.AvgSalary AS Diff
FROM Employees e
INNER JOIN DeptAvg d ON d.DepartmentID = e.DepartmentID;
--10.	Qiyməti öz kateqoriyasındakı məhsulların orta qiymətindən yüksək olan məhsulları göstərin. ProductName, Category və Price çıxsın.
SELECT P.ProductName,P.Category,P.Price FROM Products P
WHERE P.Price > (SELECT AVG(P2.Price) FROM Products P2
                 WHERE P2.Category = p.Category);