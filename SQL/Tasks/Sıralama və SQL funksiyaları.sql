USE MyFirstDB
--Sıralama və SQL funksiyaları

DROP TABLE IF EXISTS Sales;
GO
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    SaleDate DATE,
    City NVARCHAR(30),
    Channel NVARCHAR(20),
    Category NVARCHAR(30),
    Product NVARCHAR(50),
    Quantity INT,
    UnitPrice DECIMAL(10,2)
);
GO
INSERT INTO Sales VALUES
    (1, N'2026-01-03', N'Bakı', N'Mağaza', N'Kompüter', N'Noutbuk', 2, 1500.00),
    (2, N'2026-01-05', N'Bakı', N'Onlayn', N'Aksesuar', N'Qulaqlıq', 5, 120.00),
    (3, N'2026-01-08', N'Gəncə', N'Mağaza', N'Mobil', N'Planşet', 3, 900.00),
    (4, N'2026-01-12', N'Sumqayıt', N'Mağaza', N'Aksesuar', N'Klaviatura', 10, 60.00),
    (5, N'2026-01-15', N'Bakı', N'Mağaza', N'Aksesuar', N'Mouse', 20, 30.00),
    (6, N'2026-01-19', N'Gəncə', N'Onlayn', N'Kompüter', N'Monitor', 4, 450.00),
    (7, N'2026-01-24', N'Bakı', N'Onlayn', N'Mobil', N'Telefon', 2, 1100.00),
    (8, N'2026-02-02', N'Sumqayıt', N'Onlayn', N'Kompüter', N'Noutbuk', 1, 1500.00),
    (9, N'2026-02-06', N'Bakı', N'Mağaza', N'Kompüter', N'Printer', 3, 380.00),
    (10, N'2026-02-11', N'Gəncə', N'Mağaza', N'Aksesuar', N'Mouse', 15, 30.00),
    (11, N'2026-02-14', N'Bakı', N'Onlayn', N'Aksesuar', N'Klaviatura', 8, 60.00),
    (12, N'2026-02-20', N'Sumqayıt', N'Mağaza', N'Mobil', N'Telefon', 3, 1100.00),
    (13, N'2026-02-27', N'Gəncə', N'Onlayn', N'Mobil', N'Planşet', 2, 900.00),
    (14, N'2026-03-04', N'Bakı', N'Mağaza', N'Kompüter', N'Monitor', 5, 450.00),
    (15, N'2026-03-09', N'Bakı', N'Onlayn', N'Kompüter', N'Noutbuk', 3, 1500.00),
    (16, N'2026-03-13', N'Sumqayıt', N'Onlayn', N'Aksesuar', N'Qulaqlıq', 6, 120.00),
    (17, N'2026-03-18', N'Gəncə', N'Mağaza', N'Kompüter', N'Printer', 2, 380.00),
    (18, N'2026-03-22', N'Bakı', N'Mağaza', N'Mobil', N'Planşet', 4, 900.00),
    (19, N'2026-03-27', N'Gəncə', N'Onlayn', N'Aksesuar', N'Mouse', 25, 30.00),
    (20, N'2026-04-02', N'Sumqayıt', N'Mağaza', N'Kompüter', N'Monitor', 3, 450.00),
    (21, N'2026-04-08', N'Bakı', N'Onlayn', N'Aksesuar', N'Qulaqlıq', 4, 120.00),
    (22, N'2026-04-14', N'Bakı', N'Mağaza', N'Mobil', N'Telefon', 1, 1100.00),
    (23, N'2026-04-21', N'Gəncə', N'Mağaza', N'Kompüter', N'Noutbuk', 2, 1500.00),
    (24, N'2026-04-28', N'Sumqayıt', N'Onlayn', N'Mobil', N'Telefon', 2, 1100.00);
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
    (3, N'Rəşad Quliyev', N'Bakı', N'0703456789', N'rashad@gmail.com', N'2024-07-02'),
    (4, N'Nigar Əliyeva', N'Sumqayıt', N'0553456789', N'nigar@mail.az', N'2024-09-15'),
    (5, N'Tural Rəhimov', N'Bakı', N'0704567890', N'tural@mail.az', N'2025-01-10'),
    (6, N'Aysel Cəfərova', N'Şəki', N'0555678901', N'aysel@gmail.com', N'2025-02-18'),
    (7, N'Murad İsmayılov', N'Gəncə', N'0505678901', N'murad@firma.az', N'2025-03-25'),
    (8, N'Səbinə Hüseynova', N'Lənkəran', N'0516789012', N'sabina@gmail.com', N'2025-06-30'),
    (9, N'Elçin Bayramov', N'Bakı', N'0777890123', N'elchin@mail.az', N'2025-08-14'),
    (10, N'Günel Abbasova', N'Sumqayıt', N'0508901234', N'gunel@gmail.com', N'2025-11-05');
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

--PRAKTIKA

--1.	Məhsulların adını və qiymətini ucuzdan bahaya doğru sıralayın.
SELECT ProductID,ProductName,Price FROM Products
ORDER BY Price,ProductName;
--2.	Məhsulların adını və qiymətini bahadan ucuza doğru sıralayın.
SELECT ProductID,ProductName,Price FROM Products
ORDER BY Price DESC,ProductName DESC;
--3.	Satışların SaleID, City və SaleDate sütunlarını əvvəlcə şəhərə görə əlifba sırası ilə, eyni şəhərdə isə tarixə görə sıralayın.
SELECT SaleID,Product,City,SaleDate FROM Sales
ORDER BY City,SaleDate;
--4.	Ən bahalı 3 məhsulu göstərin.
SELECT TOP 3 * FROM Products
ORDER BY Price DESC;
--5.	Məhsulları qiymətə görə ucuzdan bahaya sıralayın. İlk 3 məhsulu atlayıb növbəti 3 məhsulu göstərin.
SELECT ProductID,ProductName,Price FROM Products
ORDER BY Price OFFSET 3 ROWS FETCH NEXT 3 ROWS ONLY;
--6.	Hər məhsulu qiymətinə görə qruplaşdırın: 500-dən çox olanlar Bahalı, 100 ilə 500 arasında olanlar (100 və 500 daxil) Orta, 100-dən az olanlar Ucuz. ProductName, Price və PriceLevel sütunlarını göstərin.
SELECT ProductName,Price,
    CASE 
        WHEN Price > 500 THEN N'Bahali'
        WHEN Price >= 100 THEN N'Orta'
        ELSE N'Ucuz'
    END AS PriceLevel FROM Products;
--7.	Müştərilərin e-poçt ünvanını böyük hərflərlə və uzunluğunu (simvol sayını) göstərin. Sütunlar: Email, UpperEmail, EmailLength.
Select CustomerID,FullName,Email,
    UPPER(Email) AS UpperEmail,Len(Email) AS EmailLength FROM Customers;
--8.	Hər müştərinin e-poçt ünvanından yalnız @ işarəsindən əvvəlki hissəni (istifadəçi adını) ayırın.
SELECT FullName,Email,
    LEFT(Email,CHARINDEX('@',Email)-1) AS UserName FROM Customers;
--9.	Hər müştərinin telefon nömrəsinin ilk 3 rəqəmini (operator kodu) OperatorCode adı ilə göstərin.
SELECT FullName,Phone,
   SUBSTRING(Phone,1,3) AS OperatorCode FROM Customers;
--10.	Hər satışın ödəniş son tarixi satış günündən 30 gün sonradır. SaleID, SaleDate və DueDate göstərin.
SELECT SaleID,Product,SaleDate,
    DATEADD(DAY,30,SaleDate) AS DueDate
FROM Sales;



--HOME TASK