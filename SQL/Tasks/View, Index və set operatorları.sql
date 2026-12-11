--View, Index və set operatorları
USE MyFirstDB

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
 
DROP TABLE IF EXISTS Clients2025;
GO
CREATE TABLE Clients2025 (
    ClientID INT PRIMARY KEY,
    FullName NVARCHAR(60),
    City NVARCHAR(30)
);
GO
INSERT INTO Clients2025 VALUES
    (1, N'Əli Məmmədov', N'Bakı'),
    (2, N'Leyla Həsənova', N'Gəncə'),
    (3, N'Rəşad Quliyev', N'Bakı'),
    (4, N'Nigar Əliyeva', N'Sumqayıt'),
    (5, N'Tural Rəhimov', N'Bakı'),
    (6, N'Aysel Cəfərova', N'Şəki');
GO
 
DROP TABLE IF EXISTS Clients2026;
GO
CREATE TABLE Clients2026 (
    ClientID INT PRIMARY KEY,
    FullName NVARCHAR(60),
    City NVARCHAR(30)
);
GO
INSERT INTO Clients2026 VALUES
    (1, N'Leyla Həsənova', N'Gəncə'),
    (2, N'Tural Rəhimov', N'Bakı'),
    (3, N'Murad İsmayılov', N'Gəncə'),
    (4, N'Səbinə Hüseynova', N'Lənkəran'),
    (5, N'Əli Məmmədov', N'Bakı'),
    (6, N'Elçin Bayramov', N'Bakı');
GO

--Praktika
--1.	Yalnız Bakı şəhərindəki satışları göstərən BakuSales adlı view yaradın. View-da SaleID, SaleDate, Product, Quantity və UnitPrice sütunları olsun.
CREATE VIEW BakuSales AS SELECT SaleID,SaleDate,Product,Quantity,UnitPrice FROM Sales
WHERE City = N'Bakı' ;
GO
--2.	BakuSales view-dan bütün sətirləri çıxarın.
SELECT * FROM BakuSales;
--3.	BakuSales view-dan miqdarı 5-dən çox olan satışları göstərin.
SELECT * FROM BakuSales
WHERE Quantity > 5;
--4.	Employees cədvəlinin maaş və bonus sütunlarını gizlədən EmployeePublic adlı view yaradın. View-da yalnız EmployeeID, FullName və DepartmentID olsun.
CREATE VIEW EmployeePublic AS SELECT EmployeeID,FullName,DepartmentID FROM Employees;
GO
SELECT * FROM EmployeePublic;
--5.	BakuSales view-nu silin.
DROP VIEW BakuSales
--6.	Sales cədvəlində City sütunu üzrə tez-tez axtarış edilir. Bu sütun üçün IX_Sales_City adlı indeks yaradın.
CREATE INDEX IX_Sales_City ON Sales(City)
EXEC sp_helpindex 'Sales';
DROP INDEX IX_Sales_City ON Sales;
--7.	İndeks axtarışı sürətləndirir. Bəs INSERT, UPDATE və DELETE əməliyyatlarına necə təsir edir? Səbəbini bir cümlə ilə yazın.
--Cavab: INSERT, UPDATE və DELETE yavaşlayır, çünki hər dəyişiklikdə cədvəlin özü ilə birlikdə indeks də yenilənməlidir.
--8.	Clients2025 və Clients2026 cədvəllərindəki müştərilərin (FullName və City) ümumi siyahısını təkrarsız çıxarın.
SELECT FullName,City FROM Clients2025
UNION
SELECT FullName,City FROM Clients2026
ORDER BY FullName;
--9.	Hər iki ildə də olan müştəriləri (FullName və City) göstərin.
SELECT FullName,City FROM Clients2025
INTERSECT
SELECT FullName,City FROM Clients2026
ORDER BY FullName;
--10.	Yalnız 2025-ci ildə olub, 2026-cı ildə olmayan müştəriləri (FullName və City) göstərin.
SELECT FullName,City FROM Clients2025
EXCEPT
SELECT FullName,City FROM Clients2026
ORDER BY FullName;

--Ev tapşırığı
--1.	Məbləği (miqdar vurulsun qiymətə) 3000-dən çox olan satışları göstərən HighValueSales adlı view yaradın. View-da SaleID, Product və Amount sütunları olsun.
CREATE VIEW HighValueSales AS SELECT SaleID,Product,UnitPrice * Quantity AS Amount FROM Sales
WHERE UnitPrice * Quantity > 3000;
SELECT * FROM HighValueSales 
--2.	HighValueSales view-dan məbləği ən böyük 2 satışı göstərin.
SELECT TOP 2 * FROM HighValueSales
ORDER BY Amount DESC
--3.	HighValueSales view-nu dəyişin: artıq məbləği 2000-dən çox olan satışlar görünsün.
ALTER VIEW HighValueSales AS SELECT SaleID,Product,UnitPrice * Quantity AS Amount FROM Sales
WHERE UnitPrice * Quantity > 2000;
--4.	HighValueSales view-nu silin.
DROP VIEW HighValueSales
--5.	Employees cədvəlində DepartmentID üzrə tez-tez axtarış edilir. Bunun üçün IX_Employees_Dept adlı indeks yaradın.
CREATE INDEX IX_Employees_Dept ON Employees(DepartmentID)
EXEC sp_helpindex Employees;
--6.	Clients2025 və Clients2026 cədvəllərindəki müştərilərin (FullName və City) siyahısını təkrarları da saxlamaqla birləşdirin.
SELECT FullName,City FROM Clients2025
UNION ALL
SELECT FullName,City FROM Clients2026;
--7.	Əvvəlki tapşırığın sorğusunu UNION ilə də işlədin. Hər iki halda neçə sətir alınır və niyə fərqlənir?
SELECT FullName,City FROM Clients2025
UNION
SELECT FullName,City FROM Clients2026;
--8.	2025-də də, 2026-da da olan və Bakıdan olan müştərilərin adlarını göstərin.
SELECT FullName,City FROM Clients2025
WHERE City = N'Bakı'
INTERSECT
SELECT FullName,City FROM Clients2026;
--9.	Yalnız 2026-cı ildə olub, 2025-ci ildə olmayan müştəriləri (FullName və City) göstərin.
SELECT FullName,City FROM Clients2026
EXCEPT
SELECT FullName,City FROM Clients2025;
--10.	Bir cədvəldə neçə clustered indeks ola bilər? Nonclustered indekslər haqqında nə demək olar?
--Cavab: Bir cədvəldə yalnız 1 clustered indeks ola bilər, çünki o, sətirlərin fiziki sırasını müəyyən edir.
--Nonclustered indekslər isə çox ola bilər, onlar ayrıca strukturda saxlanılır və sətirlərə işarələyici ilə bağlanır.