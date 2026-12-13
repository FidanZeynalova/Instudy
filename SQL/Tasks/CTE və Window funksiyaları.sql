--CTE və Window funksiyaları
USE ShopDB;

DROP TABLE IF EXISTS Sales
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
--1.	Hər şəhərin ümumi gəlirini ayrıca bir ara nəticədə hesablayın və həmin ara nəticədən bütün sətirləri çıxarın. Sütunlar: City və Revenue.
WITH CityRevenue AS (
     SELECT City ,SUM(Quantity * UnitPrice) AS Revenue
     FROM Sales
     GROUP BY City)
Select City,Revenue
FROM CityRevenue;
--2.	Əvvəlki ara nəticədən yalnız gəliri 10000-dən çox olan şəhərləri göstərin.
WITH CityRevenue AS(
     SELECT City,SUM(UnitPrice * Quantity) AS Revenue
     FROM Sales
     GROUP BY City)
SELECT City,Revenue FROM CityRevenue
WHERE Revenue > 10000;
--3.	Satışları məbləğin azalması ilə nömrələyin (ən böyük məbləğ 1). Məbləğ eyni olduqda SaleID kiçik olan əvvəl gəlsin. Sütunlar: SaleID, Amount, RowNum.
WITH SaleAmount AS(
       SELECT SaleID,
       UnitPrice * Quantity AS Amount
       FROM Sales)
SELECT SaleID,Amount,
       ROW_NUMBER() OVER(ORDER BY Amount DESC,SaleID ASC) AS RowNum FROM SaleAmount
ORDER BY RowNum DESC;
--4.	İşçiləri maaşın azalması ilə sıralayın. Bərabər maaşlara eyni sıra verilsin, bərabərlikdən sonra isə sıra nömrəsi atlansın (1, 2, 2, 4 kimi). Sütunlar: FullName, Salary, SalaryRank.
SELECT FullName,Salary, RANK() OVER(
         ORDER BY Salary DESC) AS SalaryRank FROM Employees
ORDER BY Salary DESC;
--5.	Eyni tapşırığı elə edin ki, bərabərlikdən sonra sıra nömrəsi atlanmasın (1, 2, 2, 3 kimi). Sütunlar: FullName, Salary, SalaryRank.
SELECT FullName,Salary,
       DENSE_RANK() OVER(ORDER BY Salary DESC) AS SalaryRank FROM Employees
ORDER BY Salary DESC;
--6.	Hər şöbənin daxilində işçiləri maaşın azalması ilə sıralayın (hər şöbədə sıra yenidən 1-dən başlasın, bərabər maaşlara eyni sıra verilsin). Sütunlar: FullName, DepartmentID, Salary, DeptRank.
SELECT FullName,DepartmentID,Salary,
       RANK() OVER(PARTITION BY DepartmentID ORDER BY Salary DESC) AS DeptRank FROM Employees
ORDER BY DepartmentID,Salary DESC;
--7.	Hər satışın yanında həmin satışın şəhərinin ümumi gəlirini göstərin (sətirlər itməsin). Sütunlar: SaleID, City, Amount, CityTotal.
WITH SaleAmount AS (
     Select SaleID,City,UnitPrice * Quantity AS Amount FROM Sales)
Select SaleID,City,Amount,
       SUM(Amount) OVER(PARTITION BY SaleID) AS CityTotal FROM SaleAmount;
--8.	Satışları tarixə görə sıralayın və hər satışın yanında əvvəlki satışın məbləğini göstərin. Sütunlar: SaleID, SaleDate, Amount, PrevAmount.
SELECT SaleID,SaleDate,UnitPrice * Quantity AS Amount,
       LAG(UnitPrice * Quantity) OVER(ORDER BY SaleDate) AS PrevAmount FROM Sales   
ORDER BY SaleDate;
--9.	Satışları tarixə görə sıralayın və hər satışda indiyədək yığılmış ümumi gəliri göstərin. Sütunlar: SaleID, SaleDate, Amount, RunningTotal.
SELECT SaleID,
       SaleDate,
       SUM(UnitPrice * Quantity)OVER(ORDER BY SaleDate,SaleID) AS RunningTotal FROM Sales
ORDER BY SaleDate,SaleID;
--10.	Satışları tarixə görə sıralayın və hər satışın yanında növbəti satışın məbləğini göstərin. Sütunlar: SaleID, SaleDate, Amount, NextAmount.
SELECT SaleID,SaleDate,
       UnitPrice * Quantity AS Amount,
       LEAD(UnitPrice * Quantity) OVER(ORDER BY SaleDate) AS NextAmount FROM Sales
ORDER BY SaleDate;

--Ev tapşırığı
--1.	Hər kateqoriya üzrə satışların sayını ara nəticədə hesablayın, sonra satış sayı 7-dən çox olan kateqoriyaları göstərin.
--2.	Hər məhsul üzrə ümumi gəliri ara nəticədə hesablayın və gəliri ən yüksək olan 3 məhsulu göstərin.
--3.	Hər şəhərin daxilində satışları tarixə görə nömrələyin (hər şəhərdə nömrələmə 1-dən başlasın). Sütunlar: City, SaleDate, SaleID, RowNum.
--4.	Hər şöbənin daxilində işçilərə maaşa görə sıra verin. Bərabər maaşlara eyni sıra verilsin və sıra nömrəsi atlanmasın. Sütunlar: FullName, DepartmentID, Salary, DeptRank.
--5.	Hər işçinin yanında onun şöbəsinin orta maaşını göstərin (sətirlər itməsin). Sütunlar: FullName, DepartmentID, Salary, DeptAvg.
--6.	Hər şəhərin daxilində satışları tarixə görə sıralayın və əvvəlki satışın məbləğini göstərin. Sütunlar: City, SaleDate, Amount, PrevAmount.
--7.	Hər şəhərin daxilində satışları tarixə görə sıralayın və həmin şəhər üzrə yığılan ümumi gəliri göstərin. Sütunlar: City, SaleDate, Amount, RunningTotal.
--8.	Hər şəhər üzrə ən böyük məbləğli satışı göstərin. Sütunlar: City, SaleID, Amount.
--9.	Hər şöbədə ən yüksək maaş alan işçini göstərin. Sütunlar: DepartmentID, FullName, Salary.
--10.	Hər işçinin maaşını və bütün işçilərin ümumi maaş cəmini eyni sətirdə göstərin. Sütunlar: FullName, Salary, TotalSalary.
