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

SELECT * FROM Sales 
DROP TABLE Sales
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
SELECT * FROM Products


--TASK 1 - Bakı şəhərində edilmiş satışları göstərin.
SELECT * FROM Sales
--WHERE City = N'Bakı';
WHERE UPPER(City) = UPPER(N'Bakı')

--TASK 2 - Miqdarı 10-dan çox olan satışları göstərin.
SELECT * FROM Sales
WHERE Quantity > 10;

--TASK 3 - Vahid qiyməti 1000 və ya daha çox olan satışların SaleID, Product və UnitPrice sütunlarını göstərin.
SELECT SaleID,Product,UnitPrice FROM Sales
WHERE UnitPrice >= 1000;

--TASK 4 - Gəncə şəhərində və onlayn kanalla edilmiş satışları göstərin.
SELECT * FROM Sales
WHERE City = N'Gəncə' AND Channel = N'Onlayn';

--TASK 5 - Noutbuk və ya Telefon satılan sətirləri göstərin.
SELECT * FROM Sales
WHERE Product IN (N'Noutbuk',N'Telefon');

--TASK 6 - 2026-03-01 tarixindən sonra edilmiş satışları göstərin.
SELECT * FROM Sales
WHERE SaleDate > '2026-03-01'

--TASK 7 - Kateqoriyası Aksesuar olmayan satışları göstərin.
SELECT * FROM Sales
WHERE Category <> N'Aksesuar'

--TASK 8 - Miqdarı 3 ilə 5 arasında olan satışları göstərin (3 və 5 də daxildir).
SELECT * FROM Sales
WHERE Quantity BETWEEN 3 AND 5;

--TASK 9 - Məhsulunun adı M hərfi ilə başlayan satışları göstərin.
SELECT * FROM Sales
WHERE Product LIKE N'M%'

--TASK 10 - Şəhəri Bakı və ya Gəncə olmayan satışları göstərin.
SELECT * FROM Sales
WHERE NOT City IN (N'Bakı',N'Gəncə')





--HOME TASK
--1.	Sumqayıt şəhərindəki satışları göstərin.

SELECT * FROM Sales
WHERE City = N'Sumqayıt';

--2.	Kateqoriyası Mobil olan satışların SaleID, Product və Quantity sütunlarını göstərin.

SELECT SaleID,Product,Quantity FROM Sales
WHERE Category = N'Mobil';

--3.	Vahid qiyməti 500-dən çox və miqdarı 2-dən çox olan satışları göstərin.

SELECT * FROM Sales
WHERE UnitPrice >= 500 AND Quantity >= 2;

--4.	Fevral ayında (2026-02-01 ilə 2026-02-28 arasında) edilmiş satışları göstərin.

SELECT * FROM Sales
WHERE SaleDate BETWEEN '2026-02-01' AND '2026-02-28';

--5.	Bakı və ya Gəncə şəhərində edilmiş və kanalı Onlayn olan satışları göstərin.

SELECT * FROM Sales
WHERE (City IN (N'Bakı',N'Gəncə')) AND Channel = N'Onlayn';

--6.	Products cədvəlindən qiyməti 100 ilə 500 arasında olan məhsulları göstərin.

SELECT * FROM Products
WHERE  Price BETWEEN 100 AND 500;

--7.	Products cədvəlindən kateqoriyası Aksesuar və ya Mobil olan məhsulların adını və qiymətini göstərin.

SELECT ProductID,ProductName,Price FROM Products
WHERE Category IN(N'Aksesuar',N'Mobil');

--8.	Products cədvəlindən adı r hərfi ilə bitən məhsulları göstərin.

SELECT * FROM Products
WHERE ProductName LIKE '%r';

--9.	Products cədvəlindən anbar sayı 50-dən az və qiyməti 100-dən çox olan məhsulları göstərin.

SELECT * FROM Products
WHERE Stock <= 50 AND Price >= 100;


--10.	Products cədvəlindən adının ikinci hərfi o olan məhsulları göstərin.

SELECT * FROM Products
WHERE ProductName LIKE N'_o%';
