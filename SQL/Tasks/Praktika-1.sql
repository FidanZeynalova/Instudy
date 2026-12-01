
--CREATE DATABASE SecondDB;
USE SecondDB;


DROP TABLE IF EXISTS Sales;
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

SELECT * FROM Sales
--DROP TABLE Sales  əgər silmək istəsək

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
 
DROP TABLE IF EXISTS Products;
CREATE TABLE Products (
        ProductID INT PRIMARY KEY,
        ProductName NVARCHAR(50),
        Category NVARCHAR(30),
        Price DECIMAL(10,2),
        Stock INT
  );


SELECT * FROM Products;
DROP TABLE Products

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



--TASK 1
--Sales cədvəlindən bütün sətirləri və bütün sütunları çıxarın.

SELECT DISTINCT City FROM Sales;

SELECT DISTINCT Channel FROM Sales

SELECT DISTINCT Product FROM Sales


--TASK 2
--Hər satış üçün yalnız tarixi, şəhəri və məhsulun adını göstərin.
SELECT SaleDate,City,Product
FROM Sales;



--TASK 3
--Satış olan şəhərlərin siyahısını çıxarın. Hər şəhər bir dəfə görünsün.

SELECT DISTINCT City FROM Sales

--TASK 4
--Hansı kateqoriya və satış kanalı cütlükləri mövcuddur? Eyni cütlük təkrar çıxmas
SELECT DISTINCT Category,Channel
FROM Sales;

--TASK 5
--Product sütununu Mehsul, Quantity sütununu Say adı ilə göstərin.
SELECT Product as Mehsul,
    Quantity as Say
FROM Sales 


--TASK 6
--Hər satışın məbləğini (say vurulsun vahid qiymətə) hesablayın. SaleID, Product və Amount sütunlarını göstərin.
SELECT SaleID,Product,Quantity,UnitPrice,
Quantity * UnitPrice AS Amount
FROM Sales

--TASK 7 
--Sales cədvəlinə s adını verin və həmin ad vasitəsilə SaleID ilə City sütunlarını göstərin.
SELECT s.SaleID, s.City
FROM Sales AS s;

--TASK 8
--Hər satış üçün məbləği və həmin məbləğin 18 faizi olan ƏDV-ni göstərin. Sütunlar: SaleID, Amount, VAT.
SELECT  SaleID,
Quantity * UnitPrice AS Amount, 
Quantity * UnitPrice * 0.18 AS VAT
FROM Sales;


--TASK 9
--Hər satış üçün məhsulun adını, vahid qiymətini və 10 faiz endirimli qiymətini göstərin. Sonuncu sütunun adı DiscountedPrice olsun.
SELECT SaleID, Product, UnitPrice,
UnitPrice * 0.9 AS DiscountedPrice
FROM Sales;

--TASK 10
--Hansı məhsul hansı vahid qiymətlə satılıb? Təkrarsız siyahı çıxarın.
SELECT DISTINCT Product,UnitPrice 
FROM Sales




--HOME TASK
--TASK 1 - Satışların kateqoriyalarını təkrarsız siyahı ilə göstərin.
SELECT DISTINCT Category
FROM Sales;

--TASK 2 - Hər satış üçün tarixi, şəhəri və kanalı göstərin.
SELECT SaleDate, City, Channel
FROM Sales;

--TASK 3 - Hansı satış kanalları var? Hər kanal bir dəfə görünsün.
SELECT DISTINCT Channel
FROM Sales;

--TASK 4 - Şəhər və kanal cütlüklərinin təkrarsız siyahısını çıxarın.
SELECT DISTINCT City, Channel
FROM Sales;

--TASK 5 - SaleDate sütununu Tarix, City sütununu Seher adı ilə göstərin.
SELECT SaleDate AS Tarix,
       City     AS Seher
FROM Sales;

--TASK 6 - Hər satış üçün SaleID, Product, Quantity, UnitPrice və hesablanmış Amount sütunlarını göstərin.
SELECT SaleID,
       Product,
       Quantity,
       UnitPrice,
       Quantity * UnitPrice AS Amount
FROM Sales;

--TASK 7 - Hər satış üçün məbləğin 5 faizi olan komissiyanı hesablayın. SaleID, Amount və Commission göstərilsin.
SELECT SaleID,
       Quantity * UnitPrice        AS Amount,
       Quantity * UnitPrice * 0.05 AS Commission
FROM Sales;

--TASK 8 - Products cədvəlindən məhsulun adını, qiymətini və qiymətin 20 manat artırılmış halını (NewPrice) göstərin.
SELECT ProductName,
       Price,
       Price + 20 AS NewPrice
FROM Products;

--TASK 9 - Products cədvəlindən hər məhsulun anbardakı ümumi dəyərini (qiymət vurulsun anbar sayına) hesablayın. ProductName və StockValue göstərilsin.
SELECT ProductName,
       Price * Stock AS StockValue
FROM Products;


--TASK 10 - Products cədvəlinə p adını verin və p.ProductName ilə p.Category sütunlarını göstərin.
SELECT p.ProductName,
       p.Category
FROM Products AS p;

