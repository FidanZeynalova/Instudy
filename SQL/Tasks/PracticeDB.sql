--General Tasks FROM Claude

CREATE DATABASE PracticeDB;
USE PracticeDB;
GO
DROP DATABASE PracticeDB

DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Sales;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Clients2025;
DROP TABLE IF EXISTS Clients2026;
GO

-- Sales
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

-- Products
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

-- Customers 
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

-- Orders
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

-- Employees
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

-- Clients2025, Clients2026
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

-- Yoxlama: hər cədvəldə neçə sətir olduğunu göstərir
SELECT 'Sales' AS TableName, COUNT(*) AS Rows FROM Sales
UNION ALL SELECT 'Products', COUNT(*) FROM Products
UNION ALL SELECT 'Customers', COUNT(*) FROM Customers
UNION ALL SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL SELECT 'Employees', COUNT(*) FROM Employees
UNION ALL SELECT 'Clients2025', COUNT(*) FROM Clients2025
UNION ALL SELECT 'Clients2026', COUNT(*) FROM Clients2026;


--EXAM 1
--1. İşçilərin adını, soyadını və adının ilk 3 hərfi ilə soyadının son 2 hərfinin birləşməsindən ibarət kod adlı sütunu çıxarın.
--2. Soyadında 'son' hissəsi olan işçilərin soyadını, həmin hissə 'XXX' ilə əvəz olunmuş şəkildə çıxarın.
--3. İşçilərin adını, soyadını və işə qəbul tarixindən 90 gün sonraya düşən tarixi (sınaq müddətinin bitməsi) çıxarın.
--4. İşçilərin adını, soyadını və işə qəbul olunduğu gündən həmin ilin 31 dekabrına qədər neçə gün qaldığını çıxarın.
--5. İşçilərin adını, soyadını və komissiya statusunu çıxarın: komissiyası varsa 'Var', yoxdursa 'Yoxdur'.
--6. Job_id-sində 'MAN' və ya 'MGR' hissəsi olan, maaşı 8000-dən çox olan işçilərin ad, soyad, job_id və maaş məlumatını çıxarın.
--7. İşçilərin işə qəbul olunduğu ayın adı üzrə (ili nəzərə almadan) sayını çıxarın. Yalnız sayı 10-dan çox olan aylar qalsın.
--8. Hər department_id və job_id kombinasiyası üzrə işçi sayını və orta maaşı çıxarın. Yalnız orta maaşı 6000-dən çox olanlar qalsın.
--9. Hər ölkə üzrə (country_id) yerləşən location sayını çıxarın.
--10. Maaşı öz departamentinin orta maaşından yüksək olan işçilərin ad, soyad, department_id və maaş məlumatını çıxarın.
--11. Ən çox işçisi olan departamentin adını və işçi sayını çıxarın.
--12. İş yerini dəyişmiş işçilərin adını, soyadını, əvvəlki vəzifəsinin adını (job_title) və həmin vəzifədə işlədiyi başlanğıc və bitmə tarixlərini çıxarın.
--13. Hər regionun adını və orada yerləşən ölkələrin sayını çıxarın.
--14. Ölkə adı 'United Kingdom' olan ölkədə yerləşən departamentlərin adını və şəhərini çıxarın.
--15.Heç bir işçisi olmayan departamentlərin department_id və department_name məlumatını çıxarın.
--16.Maaş sıralamasında ikinci ən yüksək maaşı çıxarın.
--17.İş yerini dəyişmiş, yəni job_history cədvəlində qeydi olan işçilərin ad və soyadını çıxarın.
--18.İşçilərin adını, soyadını, departament adını, şəhərini və job_title məlumatını çıxarın.
--19.Bütün departamentlərin adını və işçi sayını çıxarın. İşçisi olmayan departamentlər də 0 ilə siyahıda olsun.
--20.Öz menecerindən çox maaş alan işçilərin adını, maaşını, menecerin adını və maaşını çıxarın.


--EXAM 2
--1. İşçilərin adını, soyadını və soyadının ilk hərfi ilə adının son 3 hərfinin birləşməsindən ibarət, böyük hərflərlə yazılmış kod adlı sütunu çıxarın.
--2. Job_id-sində 'REP' hissəsi olan işçilərin job_id-sini, həmin hissə 'SALES' ilə əvəz olunmuş şəkildə çıxarın.
--3. İşçilərin adını, soyadını və işə qəbul tarixindən 6 ay sonraya düşən tarixi çıxarın.
--4. İşçilərin adını, soyadını və işə qəbul olunduğu gündən bu günə qədər neçə tam ay keçdiyini çıxarın.
--5. İşçilərin adını, soyadını, maaşını və maaş kateqoriyasını çıxarın: maaş 5000-dən azdırsa 'Aşağı', 5000–10000 arasındadırsa 'Orta', 10000-dən çoxdursa 'Yüksək'.
--6. Department_id-si 50 və ya 80 olan, maaşı 6000-dən az olan və adı 'S' hərfi ilə başlayan işçilərin ad, soyad, department_id və maaş məlumatını çıxarın.
--7. İşçilərin işə qəbul olunduğu həftənin günü üzrə sayını çıxarın. Yalnız sayı 15-dən çox olan günlər qalsın.
--8. Hər department_id və manager_id kombinasiyası üzrə ən yüksək və ən aşağı maaşı çıxarın. Yalnız fərqi 3000-dən çox olanlar qalsın.
--9. Hər şəhər (city) üzrə yerləşən departamentlərin sayını çıxarın.
--10. Maaşı öz vəzifəsinin (job_id) orta maaşından aşağı olan işçilərin ad, soyad, job_id və maaş məlumatını çıxarın.
--11. Orta maaşı ən yüksək olan departamentin adını və orta maaşını çıxarın.
--12. İş yerini dəyişmiş işçilərin adını, soyadını, əvvəlki departamentinin adını (department_name) və həmin departamentdə neçə gün işlədiyini çıxarın.
--13. Hər ölkənin adını, aid olduğu regionun adını və orada yerləşən location sayını çıxarın.
--14. 'Europe' regionunda yerləşən departamentlərin adını, şəhərini və ölkə adını çıxarın.
--15. Heç bir işçinin menecer olmadığı işçilərin (yəni manager_id sütununda heç vaxt rast gəlinməyən) ad və soyadını çıxarın.
--16. Maaş sıralamasında üçüncü ən yüksək maaşı çıxarın.
--17. Job_history cədvəlində qeydi olmayan işçilərin ad və soyadını çıxarın.
--18. İşçilərin adını, soyadını, job_title, department_name və country_name məlumatını çıxarın.
--19. Bütün vəzifələrin adını (job_title) və həmin vəzifədə çalışan işçi sayını çıxarın. İşçisi olmayan vəzifələr də 0 ilə siyahıda olsun.
--20. Öz menecerindən əvvəl işə qəbul olunmuş işçilərin adını, işə qəbul tarixini, menecerin adını və onun işə qəbul tarixini çıxarın.


--★ Customers cədvəlindən şəhəri Bakı olan müştərilərin FullName və Phone sütunlarını göstərin.
SELECT FullName,Phone FROM Customers
WHERE City = N'Bakı';
--★ Employees cədvəlindən maaşı 2000-dən çox olan işçilərin FullName və Salary sütunlarını göstərin.
SELECT FullName,Salary FROM Employees
WHERE Salary > 2000;
--★★ Sales cədvəlindən kanalı Mağaza olan və kateqoriyası Kompüter olmayan satışları göstərin.
SELECT Channel,Product FROM Sales
WHERE Channel = N'Mağaza' AND Category <> N'Kompüter';
--★★ Products cədvəlindən stoku 0 olan və ya qiyməti 50-dən az olan məhsulları göstərin.
SELECT ProductName,Stock,Price FROM Products
WHERE Stock = 0 OR Price < 50;
--★★ Employees cədvəlindən 2022-01-01 və ya sonrakı tarixdə işə qəbul olunmuş və şöbəsi (DepartmentID) 1 və ya 2 olan işçiləri IN ilə göstərin.
SELECT DepartmentID,HireDate FROM Employees
WHERE DepartmentID IN(1,2) AND HireDate >= '2022-01-01';
--★★★ Customers cədvəlindən adı ov ilə bitən və qeydiyyat tarixi 2025-ci ilə düşən müştəriləri göstərin.
SELECT FullName,RegisterDate FROM Customers
WHERE FullName LIKE N'%ov' AND RegisterDate BETWEEN '2025-01-01' AND '2025-12-31';
--★★★ Sales cədvəlindən şəhəri Bakı və ya Gəncə olan və eyni zamanda (vahid qiyməti 1000-dən çox və ya miqdarı 10-dan çox) olan satışları göstərin.
SELECT SaleID,City,UnitPrice,Quantity FROM Sales
WHERE City IN(N'Bakı',N'Gəncə') AND (UnitPrice > 1000 OR Quantity > 10);

---------------------------------------------------------------------------------------------------------------------------------------------------------------

--★ Employees cədvəlində ən yüksək və ən aşağı maaşı bir sorğuda göstərin.
SELECT MAX(Salary) AS MaxSalary,
       MIN(Salary) AS MinSalary FROM Employees;
--★ Sales cədvəlində Bakı şəhərində neçə satış olub?
SELECT COUNT(SaleId) AS CountSale FROM Sales
WHERE City = N'Bakı';
--★★ Hər kanal (Channel) üzrə satışların sayını və ümumi gəliri göstərin.
SELECT Channel,
       COUNT(SaleID) AS CountSale,
       SUM(UnitPrice * Quantity)  AS TotalRevenue FROM Sales
GROUP BY Channel;
--★★ Hər şöbə üzrə maaşların cəmini və neçə işçinin bonusu olduğunu (NULL olmayanları) göstərin.
SELECT DepartmentID,
       SUM(Salary) AS TotalSalary,
       COUNT(Bonus) CountBonus FROM Employees
GROUP BY DepartmentID;
--★★★ Yalnız aprel ayındakı satışları nəzərə alaraq hər kateqoriyanın gəlirini tapın, gəliri 2000-dən çox olanları saxlayın, gəlirə görə azalan sıralayın
SELECT Category,
       SUM(UnitPrice * Quantity) AS TotalPay FROM Sales
WHERE MONTH(SaleDate) = 4
GROUP BY Category
HAVING SUM(UnitPrice * Quantity) > 2000
ORDER BY TotalPay DESC;
--★★★ Hər şəhər üçün Mağaza kanalının gəlirini və Onlayn kanalının gəlirini ayrı sütunlarda göstərin.
SELECT City, 
SUM(CASE WHEN Channel = N'Mağaza' THEN UnitPrice * Quantity ELSE 0 END) AS AmountByMagaza,
SUM(CASE WHEN Channel = N'Onlayn' THEN UnitPrice * Quantity ELSE 0 END) AS AmountByOnlayn
FROM Sales
GROUP BY City;
--★★★ Hər ay üzrə (MONTH) satış sayını və orta satış məbləğini göstərin, yalnız satış sayı 5-dən çox olan aylar qalsın.
SELECT MONTH(SaleDate) AS Month,
       COUNT(SaleID) AS CountSale,
       AVG(UnitPrice * Quantity) AS AvgPrice FROM Sales
GROUP BY MONTH(SaleDate)
HAVING COUNT(SaleID) > 5
ORDER BY MONTH(SaleDate);

--------------------------------------------------------------------------------------------------------------------------------------


--★ Statusu Gözləyir olan sifarişlərin OrderID, müştərinin adını və şəhərini göstərin.
SELECT o.OrderID,c.FullName,c.City,o.Status FROM Orders o
JOIN Customers c ON c.CustomerID = o.CustomerID
WHERE o.Status = N'Gözləyir';
--★★ Hər sifariş üçün OrderID, müştərinin adı və məhsulun adını göstərin (üç cədvəl).
SELECT o.OrderID,c.FullName,p.ProductName FROM Orders o
JOIN Customers c ON c.CustomerID = o.CustomerID
JOIN Products p ON p.ProductID = o.ProductID;
--★★ Kateqoriyası Aksesuar olan məhsul sifariş etmiş müştərilərin adlarını təkrarsız göstərin.
SELECT DISTINCT c.FullName,p.Category FROM Customers c
JOIN Orders o ON o.CustomerID = c.CustomerID
JOIN Products p ON p.ProductID = o.ProductID
WHERE Category = N'Aksesuar';
--★★ Hər müştərinin adını və ən son sifarişinin tarixini göstərin. Sifarişi olmayanlar da siyahıda olsun.
SELECT c.FullName,MAX(o.OrderDate) AS LastOrder FROM Customers c
LEFT JOIN Orders o ON o.CustomerID = c.CustomerID
GROUP BY c.FullName;
--★★★ Hər müştərinin ümumi xərcini (Quantity * Price) göstərin. Sifarişi olmayanlar üçün 0 görünsün
SELECT c.FullName,
       COALESCE(SUM(p.Price * o.Quantity),0) AS TotalPay FROM Customers c
LEFT JOIN Orders o ON o.CustomerID = c.CustomerID
LEFT JOIN Products p ON p.ProductID = o.ProductID
GROUP BY c.CustomerID,c.FullName;
--★★★ Hər məhsul kateqoriyası üzrə neçə müxtəlif müştərinin sifariş verdiyini göstərin. Heç sifariş olmayan kateqoriya da 0 ilə görünsün (COUNT(DISTINCT ...)).
SELECT COUNT(DISTINCT o.CustomerID) AS CountCustomer,
       p.Category FROM Orders o
JOIN Products p ON p.ProductID = o.ProductID
GROUP BY p.Category;
--★★★ Hər müştəri üçün Çatdırıldı statuslu sifarişlərin sayını göstərin. Heç çatdırılmış sifarişi olmayanlar da 0 ilə siyahıda olsun. İpucu: Status şərtini WHERE-də yox, başqa yerdə yazmalısan. Niyə?
SELECT c.FullName,
       COUNT(o.OrderID) AS CountOrder FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = O.CustomerID
                       AND o.Status = N'Çatdırıldı'
GROUP BY c.CustomerID,c.FullName;