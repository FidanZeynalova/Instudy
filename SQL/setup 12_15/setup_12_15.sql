-- 1. Verilənlər bazası
IF DB_ID(N'TrainingDB') IS NULL CREATE DATABASE TrainingDB;
GO
USE TrainingDB;
GO

-- 2. Köhnə cədvəlləri sil (əlaqə sırası ilə)
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Sales;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Departments;
GO

-- 3. Cədvəlləri yarat (CREATE TABLE)
CREATE TABLE Customers (
    CustomerID INT           NOT NULL PRIMARY KEY,
    FullName   NVARCHAR(100) NOT NULL,
    City       NVARCHAR(50)  NULL,
    Phone      VARCHAR(20)   NULL,
    Email      VARCHAR(100)  NULL
);

CREATE TABLE Products (
    ProductID   INT           NOT NULL PRIMARY KEY,
    ProductName NVARCHAR(100) NOT NULL,
    Category    NVARCHAR(50)  NOT NULL,
    Price       INT           NOT NULL,
    Cost        INT           NULL
);

CREATE TABLE Orders (
    OrderID    INT          NOT NULL PRIMARY KEY,
    CustomerID INT          NULL,
    ProductID  INT          NOT NULL,
    Quantity   INT          NOT NULL,
    OrderDate  DATE         NOT NULL,
    ShipDate   DATE         NULL,
    Discount   INT          NULL,
    Status     NVARCHAR(20) NOT NULL,
    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID) REFERENCES Customers (CustomerID),
    CONSTRAINT FK_Orders_Products
        FOREIGN KEY (ProductID) REFERENCES Products (ProductID)
);

CREATE TABLE Sales (
    SaleID    INT           NOT NULL PRIMARY KEY,
    SaleDate  DATE          NOT NULL,
    City      NVARCHAR(50)  NULL,
    Category  NVARCHAR(50)  NOT NULL,
    Product   NVARCHAR(100) NOT NULL,
    Quantity  INT           NOT NULL,
    UnitPrice INT           NOT NULL,
    Discount  INT           NULL
);

CREATE TABLE Departments (
    DepartmentID   INT          NOT NULL PRIMARY KEY,
    DepartmentName NVARCHAR(50) NOT NULL
);

CREATE TABLE Employees (
    EmployeeID   INT           NOT NULL PRIMARY KEY,
    FullName     NVARCHAR(100) NOT NULL,
    DepartmentID INT           NULL,
    ManagerID    INT           NULL,
    Salary       INT           NOT NULL,
    HireDate     DATE          NOT NULL,
    CONSTRAINT FK_Employees_Departments
        FOREIGN KEY (DepartmentID) REFERENCES Departments (DepartmentID)
);
GO

-- 4. Məlumatları daxil et (INSERT)
INSERT INTO Customers (CustomerID, FullName, City, Phone, Email) VALUES
(1, N'Əli Məmmədov',    N'Bakı',       '0501234567', 'ali@mail.az'),
(2, N'Leyla Həsənova',  N'Gəncə',      '0557654321', NULL),
(3, N'Rəşad Quliyev',   N'Sumqayıt',   NULL,         'rashad@mail.az'),
(4, N'Nigar Əliyeva',   N'Bakı',       '0516543210', 'nigar@mail.az'),
(5, N'Tural Rəhimov',   N'Gəncə',      NULL,         NULL),
(6, N'Aysel Hüseynova', NULL,          '0709876543', 'aysel@mail.az'),
(7, N'Murad Əhmədov',   N'Bakı',       '0502221100', 'murad@mail.az'),
(8, N'Günel Səfərova',  N'Mingəçevir', '0775553322', NULL);

INSERT INTO Products (ProductID, ProductName, Category, Price, Cost) VALUES
(1, N'Noutbuk',    N'Kompüter', 1500, 1200),
(2, N'Qulaqlıq',   N'Aksesuar',  200,  118),
(3, N'Planşet',    N'Mobil',     900,  700),
(4, N'Klaviatura', N'Aksesuar',   70,   41),
(5, N'Mouse',      N'Aksesuar',   40,   24),
(6, N'Monitor',    N'Kompüter',  450, NULL),
(7, N'Printer',    N'Ofis',      400,  308),
(8, N'Telefon',    N'Mobil',    1000,  780);

INSERT INTO Orders (OrderID, CustomerID, ProductID, Quantity, OrderDate,
                    ShipDate, Discount, Status) VALUES
(101, 1,    1, 1, '2026-08-28', '2026-08-30', NULL, N'Çatdırıldı'),
(102, 2,    3, 2, '2026-09-02', '2026-09-04', 10,   N'Çatdırıldı'),
(103, 3,    5, 1, '2026-09-05', '2026-09-07', NULL, N'Çatdırıldı'),
(104, 4,    2, 3, '2026-09-08', '2026-09-10', 0,    N'Yolda'),
(105, 1,    4, 2, '2026-09-12', '2026-09-14', 5,    N'Çatdırıldı'),
(106, 5,    7, 1, '2026-09-15', NULL,         NULL, N'Ləğv edildi'),
(107, 7,    2, 4, '2026-09-18', '2026-09-20', 10,   N'Çatdırıldı'),
(108, 6,    8, 1, '2026-09-21', '2026-09-23', 0,    N'Çatdırıldı'),
(109, 8,    5, 3, '2026-09-25', '2026-09-27', 5,    N'Çatdırıldı'),
(110, 2,    1, 2, '2026-09-28', NULL,         NULL, N'Gözləyir'),
(111, 3,    6, 2, '2026-10-02', '2026-10-04', 10,   N'Çatdırıldı'),
(112, 4,    3, 1, '2026-10-05', NULL,         NULL, N'Gözləyir'),
(113, NULL, 7, 2, '2026-10-07', '2026-10-09', NULL, N'Yolda'),
(114, 7,    4, 1, '2026-10-10', NULL,         NULL, N'Gözləyir');

INSERT INTO Sales (SaleID, SaleDate, City, Category, Product, Quantity,
                   UnitPrice, Discount) VALUES
(1,  '2026-08-26', N'Bakı',     N'Kompüter', N'Noutbuk',    1, 1500, 0),
(2,  '2026-08-28', N'Bakı',     N'Aksesuar', N'Qulaqlıq',   3,  200, 5),
(3,  '2026-08-30', N'Gəncə',    N'Aksesuar', N'Klaviatura', 2,   70, 10),
(4,  '2026-09-02', N'Bakı',     N'Mobil',    N'Telefon',    1, 1000, 0),
(5,  '2026-09-03', N'Sumqayıt', N'Kompüter', N'Monitor',    1,  450, 5),
(6,  '2026-09-05', N'Gəncə',    N'Aksesuar', N'Mouse',      4,   40, 0),
(7,  '2026-09-07', N'Sumqayıt', N'Aksesuar', N'Mouse',      3,   40, 5),
(8,  '2026-09-09', N'Bakı',     N'Ofis',     N'Printer',    1,  400, NULL),
(9,  '2026-09-10', N'Bakı',     N'Aksesuar', N'Klaviatura', 2,   70, NULL),
(10, '2026-09-12', N'Sumqayıt', N'Kompüter', N'Noutbuk',    1, 1500, 10),
(11, '2026-09-14', N'Bakı',     N'Kompüter', N'Monitor',    2,  450, 5),
(12, '2026-09-15', NULL,        N'Aksesuar', N'Qulaqlıq',   2,  200, NULL),
(13, '2026-09-17', N'Gəncə',    N'Aksesuar', N'Mouse',      5,   40, 0),
(14, '2026-09-19', N'Bakı',     N'Ofis',     N'Printer',    1,  400, 0),
(15, '2026-09-21', N'Bakı',     N'Mobil',    N'Planşet',    1,  900, 10),
(16, '2026-09-23', N'Gəncə',    N'Kompüter', N'Monitor',    1,  450, NULL),
(17, '2026-09-24', N'Sumqayıt', N'Kompüter', N'Monitor',    1,  450, 5),
(18, '2026-09-26', N'Bakı',     N'Aksesuar', N'Qulaqlıq',   2,  200, 10),
(19, '2026-09-28', N'Gəncə',    N'Mobil',    N'Telefon',    1, 1000, 5),
(20, '2026-10-05', N'Sumqayıt', N'Aksesuar', N'Mouse',      2,   40, 0);

INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(1, N'İT'),
(2, N'Satış'),
(3, N'Maliyyə'),
(4, N'HR');

INSERT INTO Employees (EmployeeID, FullName, DepartmentID, ManagerID,
                       Salary, HireDate) VALUES
(1,  N'Elçin Babayev',   3,    NULL, 5000, '2018-03-01'),
(2,  N'Samir Quliyev',   1,    1,    3500, '2019-06-17'),
(3,  N'Nərmin Həsənova', 1,    2,    2100, '2021-02-08'),
(4,  N'Kamran Rzayev',   1,    2,    2100, '2021-09-20'),
(5,  N'Vüsal Məmmədli',  2,    1,    2800, '2022-01-24'),
(6,  N'Orxan Əliyev',    3,    1,    3200, '2020-10-12'),
(7,  N'Lalə Əhmədova',   2,    5,    2500, '2022-03-14'),
(8,  N'Rauf Kərimov',    NULL, 2,    1800, '2023-06-01'),
(9,  N'Aytən Hüseynova', 4,    1,    2200, '2022-05-16'),
(10, N'Cavid Nəbiyev',   3,    6,    2000, '2024-01-15');
GO
