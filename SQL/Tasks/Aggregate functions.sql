--Aqreqasiya funksiyaları - COUNT, SUM, AVG, MIN, MAX, GROUP BY və HAVING 
USE SecondDB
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

--Practice
--1.	Sales cədvəlində cəmi neçə satış (sətir) var?
SELECT COUNT(SaleID) AS GeneralCount FROM Sales ;
--2.	Satılan malların ümumi miqdarını (Quantity cəmi) hesablayın.
SELECT SUM(Quantity) AS SumQuantity FROM Sales;
--3.	Bütün satışların ümumi gəlirini hesablayın.
SELECT SUM(UnitPrice * Quantity) AS Amount FROM Sales; 
--4.	Ən ucuz və ən bahalı vahid qiyməti bir sorğuda göstərin.
SELECT MAX(UnitPrice) AS MaxPrice,MIN(UnitPrice) AS MinPrice FROM Sales;
--5.	Orta vahid qiyməti hesablayın.
SELECT AVG(UnitPrice) AS AvgPrice FROM Sales;
--6.	Hər şəhər üzrə satışların sayını göstərin.
SELECT City,COUNT(SaleID) AS CountSale FROM Sales
GROUP BY City;
--7.	Hər kateqoriya üzrə ümumi gəliri göstərin.
SELECT Category,SUM(UnitPrice * Quantity) AS Amount FROM Sales
GROUP BY Category;
--8.	Hər şəhər və hər kanal üzrə satılan ümumi miqdarı göstərin.
SELECT City,Channel,SUM(Quantity) AS Amount FROM Sales
GROUP BY City,Channel;
--9.	Ümumi gəliri 5000-dən çox olan şəhərləri və onların gəlirini göstərin.
SELECT City,SUM(UnitPrice * Quantity) AS Amount FROM Sales
GROUP BY City
HAVING SUM(UnitPrice * Quantity) > 5000;
--10.	Yalnız onlayn kanaldakı satışları nəzərə alaraq hər şəhərin gəlirini göstərin.
SELECT City,SUM(UnitPrice * Quantity) AS Amount FROM Sales
WHERE Channel = N'Onlayn'
GROUP BY City;


--Home Task
--1.	Neçə fərqli məhsul satılıb?
SELECT COUNT(DISTINCT Product) FROM Sales;
--2.	Satılan miqdarın ortasını onluq kəsrlə hesablayın (tam ədədə yuvarlaqlaşmasın).
SELECT AVG(CAST(Quantity AS DECIMAL(10,2))) AS AvgQuantity FROM Sales;
--3.	Ən böyük satış məbləğini tapın.
SELECT MAX(UnitPrice * Quantity) AS MaxPrice FROM Sales;
--4.	Hər məhsul üzrə satılan ümumi miqdarı göstərin.
SELECT Product,SUM(Quantity) AS Amount FROM Sales
GROUP BY Product;
--5.	Hər kateqoriya üzrə orta vahid qiyməti göstərin.
SELECT Category,AVG(UnitPrice) AS AvgPrice FROM Sales
GROUP BY Category;
--6.	Hər şəhərdə ən böyük satış məbləğini göstərin.
SELECT City,MAX(UnitPrice*Quantity) AS MaxPrice FROM Sales
GROUP BY City;
--7.	Employees cədvəlində hər şöbədəki işçilərin sayını və orta maaşı göstərin.
SELECT DepartmentID,COUNT(EmployeeID) AS EmployeeCount,AVG(Salary) AS AvgSalary FROM Employees
GROUP BY DepartmentID;
--8.	Orta maaşı 2000-dən çox olan şöbələri göstərin.
SELECT DepartmentID,AVG(Salary) AS AvgSalary FROM Employees
GROUP BY DepartmentID
HAVING AVG(Salary) > 2000;
--9.	Satışların sayı 6-dan çox olan şəhərləri göstərin.
SELECT City,COUNT(SaleID) AS CountSale FROM Sales
GROUP BY City
HAVING COUNT(SaleID) > 6;
--10.	Satışları məbləğinə görə iki qrupa bölün: məbləği 1000 və ya çox olanlar Böyük, qalanlar Kiçik. Hər qrupda neçə satış olduğunu göstərin.
SELECT CASE 
       WHEN UnitPrice * Quantity >=1000 THEN N'Böyük'
       ELSE N'Kiçik'
    END AS SaleGroup,
COUNT(SaleID) AS ProductCount FROM Sales
GROUP BY 
        CASE
        WHEN UnitPrice * Quantity >= 1000 THEN N'Böyük'
        ELSE N'Kiçik'
    END;
