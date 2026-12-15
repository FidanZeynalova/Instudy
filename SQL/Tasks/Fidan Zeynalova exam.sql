-- Cədvəllər: Departments, Employees, Customers, Products, Orders

IF DB_ID('ExamDB') IS NULL CREATE DATABASE ExamDB;
GO
USE ExamDB;
GO

DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Departments;
GO

CREATE TABLE Departments (
    DepartmentID   INT PRIMARY KEY,
    DepartmentName NVARCHAR(50) NOT NULL
);

CREATE TABLE Employees (
    EmployeeID   INT PRIMARY KEY,
    FullName     NVARCHAR(100) NOT NULL,
    DepartmentID INT NULL REFERENCES Departments(DepartmentID),
    ManagerID    INT NULL,
    Salary       INT,
    HireDate     DATE
);

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FullName   NVARCHAR(100) NOT NULL,
    City       NVARCHAR(50) NULL,
    Phone      VARCHAR(20) NULL,
    Email      VARCHAR(100) NULL
);

CREATE TABLE Products (
    ProductID   INT PRIMARY KEY,
    ProductName NVARCHAR(100) NOT NULL,
    Category    NVARCHAR(50),
    Price       INT,
    Cost        INT NULL
);

CREATE TABLE Orders (
    OrderID    INT PRIMARY KEY,
    CustomerID INT NULL REFERENCES Customers(CustomerID),
    ProductID  INT REFERENCES Products(ProductID),
    Quantity   INT,
    OrderDate  DATE,
    ShipDate   DATE NULL,
    Discount   INT NULL,
    Status     NVARCHAR(30)
);
GO

INSERT INTO Departments VALUES
    (1, N'Satış'),
    (2, N'IT'),
    (3, N'Maliyyə'),
    (4, N'HR'),
    (5, N'Marketinq'),
    (6, N'Logistika');

INSERT INTO Employees VALUES
    (1, N'Elçin Babayev', 2, NULL, 5200, '2016-03-14'),
    (2, N'Samir Quliyev', 1, 1, 3400, '2017-06-01'),
    (3, N'Nərmin Əliyeva', 1, 2, 2100, '2021-01-15'),
    (4, N'Kamran Rzayev', 1, 2, 2100, '2022-03-20'),
    (5, N'Aynur Hacıyeva', 2, 1, 3800, '2018-09-09'),
    (6, N'Vüsal Məmmədli', 2, 5, 2900, '2022-07-11'),
    (7, N'Lalə Cəfərova', 2, 5, 2600, '2023-02-01'),
    (8, N'Orxan Nəbiyev', 3, 1, 3200, '2019-05-18'),
    (9, N'Sevinc Ağayeva', 3, 8, 2000, '2023-10-02'),
    (10, N'Rauf Kərimov', 1, 2, 1900, '2024-01-10'),
    (11, N'Günel Səfərova', 5, 1, 3000, '2020-08-24'),
    (12, N'Tural Rəhimov', 5, 11, 2300, '2022-11-07'),
    (13, N'Aysel Hüseynova', 5, 11, 1800, '2024-06-03'),
    (14, N'Murad Əhmədov', 4, 1, 2800, '2019-02-11'),
    (15, N'Nigar Əliyeva', 4, 14, 1700, '2024-09-16'),
    (16, N'Fuad Abdullayev', 1, 2, 2500, '2021-09-27'),
    (17, N'Leyla Həsənova', 3, 8, 2400, '2022-04-18'),
    (18, N'Rəşad Quliyev', 2, 5, 3300, '2020-01-20'),
    (19, N'Könül İsmayılova', 1, 2, 2200, '2023-05-08'),
    (20, N'Anar Mustafayev', 5, 11, 2100, '2023-08-14'),
    (21, N'Fidan Qasımova', 3, 8, 2600, '2021-12-06'),
    (22, N'Cavid Babayev', 2, 5, 2700, '2022-02-14'),
    (23, N'Aygün Nəbiyeva', NULL, 1, 2000, '2025-02-03'),
    (24, N'Emin Süleymanov', NULL, 1, 1800, '2025-06-16');

INSERT INTO Customers VALUES
    (1, N'Murad Nəbiyev', NULL, '0506336539', 'murad.nebiyev@mail.az'),
    (2, N'Ramin Rzayev', N'Bakı', '0501622394', 'ramin.rzayev@mail.az'),
    (3, N'Aynur Rzayeva', N'Gəncə', NULL, 'aynur.rzayeva@mail.az'),
    (4, N'Fidan İsmayılova', N'Bakı', '0516069637', 'fidan.ismayilova@mail.az'),
    (5, N'Rəşad Abdullayev', NULL, '0519657259', 'reshad.abdullayev@mail.az'),
    (6, N'Könül Əliyeva', N'Lənkəran', NULL, NULL),
    (7, N'Könül Abdullayeva', N'Sumqayıt', NULL, NULL),
    (8, N'Nigar Abdullayeva', N'Bakı', '0509668927', NULL),
    (9, N'Altay Rzayev', N'Bakı', '0513447060', NULL),
    (10, N'Arzu Hüseynova', N'Sumqayıt', '0518674483', 'arzu.huseynova@mail.az'),
    (11, N'Aytən Rzayeva', N'Şəki', '0507444511', NULL),
    (12, N'Kamran İsmayılov', N'Gəncə', NULL, 'kamran.ismayilov@mail.az'),
    (13, N'Könül Həsənova', N'Lənkəran', '0515254741', NULL),
    (14, N'Anar Babayev', NULL, '0517104699', 'anar.babayev@mail.az'),
    (15, N'Ləman İsmayılova', N'Bakı', '0514671070', 'leman.ismayilova@mail.az'),
    (16, N'Tural Əliyev', N'Bakı', '0516994733', 'tural.eliyev@mail.az'),
    (17, N'Tural Babayev', N'Bakı', '0506696703', NULL),
    (18, N'Ramin Cəfərov', N'Bakı', '0519868882', 'ramin.ceferov@mail.az'),
    (19, N'Samir Rzayev', NULL, '0517844053', 'samir.rzayev@mail.az'),
    (20, N'Sevinc Rzayeva', N'Mingəçevir', '0509961584', 'sevinc.rzayeva@mail.az'),
    (21, N'Ülvi Əliyev', N'Lənkəran', NULL, 'ulvi.eliyev@mail.az'),
    (22, N'Günel Məmmədova', N'Lənkəran', NULL, 'gunel.memmedova@mail.az'),
    (23, N'Orxan Rzayev', N'Gəncə', '0513252843', 'orxan.rzayev@mail.az'),
    (24, N'Rəşad Cəfərov', N'Bakı', '0502904764', 'reshad.ceferov@mail.az'),
    (25, N'Vüsal İsmayılov', N'Bakı', '0514743205', NULL),
    (26, N'Aygün Quliyeva', N'Bakı', '0504552566', 'aygun.quliyeva@mail.az'),
    (27, N'Səbinə Nəbiyeva', N'Bakı', NULL, NULL),
    (28, N'Lamiyə Məmmədova', N'Bakı', '0505184906', 'lamiye.memmedova@mail.az'),
    (29, N'Anar Qasımov', NULL, '0501729635', 'anar.qasimov@mail.az'),
    (30, N'Rəşad Babayev', N'Bakı', '0513581446', NULL),
    (31, N'Nərmin Əliyeva', N'Lənkəran', '0508163232', 'nermin.eliyeva@mail.az'),
    (32, N'Nərmin Məmmədova', N'Bakı', '0519114014', NULL),
    (33, N'Könül Nəbiyeva', N'Sumqayıt', NULL, 'konul.nebiyeva@mail.az'),
    (34, N'Leyla Abdullayeva', N'Gəncə', NULL, 'leyla.abdullayeva@mail.az'),
    (35, N'Ramin Əliyev', N'Sumqayıt', NULL, 'ramin.eliyev@mail.az'),
    (36, N'Emin Quliyev', N'Şəki', NULL, 'emin.quliyev@mail.az'),
    (37, N'Ləman Rzayeva', N'Gəncə', '0501037780', 'leman.rzayeva@mail.az'),
    (38, N'Könül Cəfərova', N'Bakı', '0501509088', 'konul.ceferova@mail.az'),
    (39, N'Emin Rzayev', N'Mingəçevir', NULL, 'emin.rzayev@mail.az'),
    (40, N'Təranə Abdullayeva', N'Bakı', NULL, NULL);

INSERT INTO Products VALUES
    (1, N'Noutbuk', N'Kompüter', 1500, 1200),
    (2, N'Planşet', N'Kompüter', 900, 700),
    (3, N'Monitor', N'Kompüter', 450, NULL),
    (4, N'Sistem bloku', N'Kompüter', 1250, 1000),
    (5, N'Printer', N'Kompüter', 380, 290),
    (6, N'Qulaqlıq', N'Aksesuar', 120, 70),
    (7, N'Klaviatura', N'Aksesuar', 60, 35),
    (8, N'Mouse', N'Aksesuar', 30, 18),
    (9, N'Veb-kamera', N'Aksesuar', 85, 50),
    (10, N'USB flash', N'Aksesuar', 25, 12),
    (11, N'Mikrofon', N'Aksesuar', 140, 90),
    (12, N'Telefon', N'Mobil', 1100, 850),
    (13, N'Smart saat', N'Mobil', 350, 240),
    (14, N'Telefon qabı', N'Mobil', 20, 8),
    (15, N'Powerbank', N'Mobil', 70, 45),
    (16, N'Şarj cihazı', N'Mobil', 40, 22),
    (17, N'Skaner', N'Ofis', 320, 230),
    (18, N'Proyektor', N'Ofis', 800, 600),
    (19, N'Laminator', N'Ofis', 110, NULL),
    (20, N'Kağız (top)', N'Ofis', 12, 7),
    (21, N'Tozsoran', N'Məişət', 280, 190),
    (22, N'Mikrodalğalı soba', N'Məişət', 210, 150),
    (23, N'Elektrik çaydan', N'Məişət', 55, 30),
    (24, N'Ütü', N'Məişət', 65, 38);

INSERT INTO Orders VALUES
    (1001, 24, 23, 2, '2025-01-01', '2025-01-04', NULL, N'Çatdırıldı'),
    (1002, 31, 20, 3, '2025-01-06', '2025-01-08', 0, N'Çatdırıldı'),
    (1003, 16, 10, 2, '2025-01-09', '2025-01-14', 20, N'Çatdırıldı'),
    (1004, 31, 6, 3, '2025-01-11', '2025-01-16', 10, N'Çatdırıldı'),
    (1005, 15, 11, 3, '2025-01-16', '2025-01-18', 0, N'Çatdırıldı'),
    (1006, 20, 20, 2, '2025-01-21', '2025-01-25', NULL, N'Çatdırıldı'),
    (1007, 39, 15, 2, '2025-01-22', '2025-01-28', NULL, N'Çatdırıldı'),
    (1008, 14, 8, 4, '2025-01-23', '2025-01-25', 15, N'Çatdırıldı'),
    (1009, 37, 20, 4, '2025-01-24', '2025-01-27', 0, N'Çatdırıldı'),
    (1010, 5, 2, 1, '2025-01-25', '2025-01-30', 5, N'Çatdırıldı'),
    (1011, NULL, 16, 1, '2025-01-29', '2025-02-02', 5, N'Çatdırıldı'),
    (1012, 20, 19, 1, '2025-01-29', '2025-01-31', 15, N'Çatdırıldı'),
    (1013, 36, 6, 3, '2025-01-31', '2025-02-04', 10, N'Çatdırıldı'),
    (1014, 24, 4, 1, '2025-02-07', '2025-02-13', 0, N'Çatdırıldı'),
    (1015, 33, 3, 1, '2025-02-08', '2025-02-13', NULL, N'Çatdırıldı'),
    (1016, 2, 14, 2, '2025-02-09', '2025-02-10', 10, N'Çatdırıldı'),
    (1017, 25, 8, 5, '2025-02-10', '2025-02-12', NULL, N'Çatdırıldı'),
    (1018, 3, 14, 1, '2025-02-13', '2025-02-16', 0, N'Çatdırıldı'),
    (1019, 24, 8, 5, '2025-02-15', '2025-02-20', NULL, N'Çatdırıldı'),
    (1020, 9, 13, 1, '2025-02-20', '2025-02-22', 0, N'Çatdırıldı'),
    (1021, 5, 21, 5, '2025-02-20', '2025-02-25', 0, N'Çatdırıldı'),
    (1022, 3, 23, 2, '2025-02-24', '2025-02-26', 0, N'Çatdırıldı'),
    (1023, 25, 23, 5, '2025-02-24', '2025-03-01', 0, N'Çatdırıldı'),
    (1024, 12, 7, 4, '2025-03-01', '2025-03-06', NULL, N'Çatdırıldı'),
    (1025, 31, 19, 5, '2025-03-06', '2025-03-09', 5, N'Çatdırıldı'),
    (1026, 31, 4, 1, '2025-03-09', '2025-03-10', 20, N'Çatdırıldı'),
    (1027, 20, 3, 2, '2025-03-19', '2025-03-24', 5, N'Çatdırıldı'),
    (1028, 33, 24, 2, '2025-03-22', '2025-03-24', 15, N'Çatdırıldı'),
    (1029, 10, 19, 3, '2025-03-23', NULL, NULL, N'Ləğv edildi'),
    (1030, 26, 7, 2, '2025-03-27', '2025-03-28', 5, N'Çatdırıldı'),
    (1031, 15, 10, 1, '2025-03-29', '2025-03-30', 10, N'Çatdırıldı'),
    (1032, 25, 14, 2, '2025-03-31', '2025-04-02', 15, N'Çatdırıldı'),
    (1033, 20, 18, 1, '2025-04-01', '2025-04-07', 0, N'Çatdırıldı'),
    (1034, 34, 20, 1, '2025-04-01', '2025-04-03', 0, N'Çatdırıldı'),
    (1035, 5, 8, 2, '2025-04-01', '2025-04-02', 10, N'Çatdırıldı'),
    (1036, 3, 9, 5, '2025-04-05', '2025-04-09', NULL, N'Çatdırıldı'),
    (1037, 26, 10, 1, '2025-04-09', '2025-04-10', 5, N'Çatdırıldı'),
    (1038, 3, 20, 5, '2025-04-13', '2025-04-15', 0, N'Çatdırıldı'),
    (1039, 35, 14, 2, '2025-04-14', '2025-04-16', NULL, N'Çatdırıldı'),
    (1040, 5, 24, 2, '2025-04-17', '2025-04-20', 10, N'Çatdırıldı'),
    (1041, 11, 14, 1, '2025-04-21', '2025-04-23', 10, N'Çatdırıldı'),
    (1042, 39, 10, 4, '2025-04-25', '2025-04-26', 5, N'Çatdırıldı'),
    (1043, 20, 16, 1, '2025-04-26', '2025-04-28', 20, N'Çatdırıldı'),
    (1044, 29, 20, 3, '2025-04-26', '2025-04-28', 0, N'Çatdırıldı'),
    (1045, 22, 10, 1, '2025-04-28', '2025-04-30', 0, N'Çatdırıldı'),
    (1046, 3, 3, 2, '2025-04-29', '2025-05-02', 0, N'Çatdırıldı'),
    (1047, 19, 20, 1, '2025-05-02', '2025-05-06', 10, N'Çatdırıldı'),
    (1048, 3, 22, 2, '2025-05-05', '2025-05-07', NULL, N'Çatdırıldı'),
    (1049, 25, 16, 2, '2025-05-06', '2025-05-07', NULL, N'Çatdırıldı'),
    (1050, 26, 20, 1, '2025-05-15', '2025-05-19', 10, N'Çatdırıldı'),
    (1051, 24, 20, 3, '2025-05-17', '2025-05-20', NULL, N'Çatdırıldı'),
    (1052, 23, 21, 2, '2025-05-19', '2025-05-24', 15, N'Çatdırıldı'),
    (1053, 31, 6, 1, '2025-05-20', '2025-05-23', 15, N'Çatdırıldı'),
    (1054, 7, 20, 4, '2025-05-22', '2025-05-23', NULL, N'Çatdırıldı'),
    (1055, 3, 23, 2, '2025-05-23', '2025-05-29', 0, N'Çatdırıldı'),
    (1056, 25, 24, 1, '2025-05-23', '2025-05-26', 15, N'Çatdırıldı'),
    (1057, 25, 2, 2, '2025-05-24', '2025-05-28', 15, N'Çatdırıldı'),
    (1058, 3, 15, 1, '2025-05-27', '2025-06-01', 5, N'Çatdırıldı'),
    (1059, 36, 20, 2, '2025-05-27', '2025-05-29', 0, N'Çatdırıldı'),
    (1060, 24, 14, 2, '2025-05-29', '2025-06-01', 0, N'Çatdırıldı'),
    (1061, 7, 24, 3, '2025-05-31', '2025-06-02', 0, N'Çatdırıldı'),
    (1062, 31, 23, 5, '2025-06-06', '2025-06-08', 0, N'Çatdırıldı'),
    (1063, 26, 11, 4, '2025-06-09', '2025-06-10', 0, N'Çatdırıldı'),
    (1064, 11, 7, 1, '2025-06-09', '2025-06-14', 20, N'Çatdırıldı'),
    (1065, 15, 10, 4, '2025-06-10', '2025-06-12', NULL, N'Çatdırıldı'),
    (1066, 25, 6, 2, '2025-06-11', '2025-06-12', 15, N'Çatdırıldı'),
    (1067, 40, 9, 1, '2025-06-14', '2025-06-15', 15, N'Çatdırıldı'),
    (1068, 19, 20, 1, '2025-06-14', '2025-06-15', NULL, N'Çatdırıldı'),
    (1069, 36, 10, 5, '2025-06-14', '2025-06-15', NULL, N'Çatdırıldı'),
    (1070, 27, 16, 4, '2025-06-18', '2025-06-20', 10, N'Çatdırıldı'),
    (1071, 25, 14, 1, '2025-06-21', '2025-06-23', 10, N'Çatdırıldı'),
    (1072, 26, 5, 5, '2025-06-22', '2025-06-24', 0, N'Çatdırıldı'),
    (1073, 25, 23, 2, '2025-06-24', '2025-06-28', 5, N'Çatdırıldı'),
    (1074, 5, 19, 1, '2025-06-27', '2025-06-30', NULL, N'Çatdırıldı'),
    (1075, 35, 19, 2, '2025-07-01', '2025-07-05', 15, N'Çatdırıldı'),
    (1076, 37, 11, 3, '2025-07-01', '2025-07-02', 0, N'Çatdırıldı'),
    (1077, 24, 21, 2, '2025-07-03', '2025-07-04', 15, N'Çatdırıldı'),
    (1078, 23, 14, 1, '2025-07-03', '2025-07-04', 0, N'Çatdırıldı'),
    (1079, 5, 2, 1, '2025-07-08', '2025-07-10', NULL, N'Çatdırıldı'),
    (1080, 11, 10, 2, '2025-07-11', '2025-07-12', 10, N'Çatdırıldı'),
    (1081, 10, 8, 3, '2025-07-20', '2025-07-21', 10, N'Çatdırıldı'),
    (1082, 5, 10, 2, '2025-07-23', '2025-07-27', 15, N'Çatdırıldı'),
    (1083, 10, 1, 1, '2025-07-25', '2025-07-28', NULL, N'Çatdırıldı'),
    (1084, 3, 20, 4, '2025-07-28', '2025-08-01', 20, N'Çatdırıldı'),
    (1085, 20, 9, 1, '2025-07-28', '2025-08-01', NULL, N'Çatdırıldı'),
    (1086, 24, 14, 2, '2025-07-29', '2025-07-30', 0, N'Çatdırıldı'),
    (1087, 8, 20, 5, '2025-07-30', '2025-08-02', 10, N'Çatdırıldı'),
    (1088, 19, 5, 1, '2025-07-30', '2025-08-05', NULL, N'Çatdırıldı'),
    (1089, 14, 15, 1, '2025-08-03', NULL, 10, N'Ləğv edildi'),
    (1090, NULL, 9, 2, '2025-08-06', NULL, 0, N'Ləğv edildi'),
    (1091, 15, 6, 2, '2025-08-08', '2025-08-09', NULL, N'Çatdırıldı'),
    (1092, 25, 14, 1, '2025-08-08', '2025-08-10', 10, N'Çatdırıldı'),
    (1093, 26, 15, 3, '2025-08-09', '2025-08-10', NULL, N'Çatdırıldı'),
    (1094, 11, 16, 2, '2025-08-11', '2025-08-12', 0, N'Çatdırıldı'),
    (1095, 31, 16, 5, '2025-08-12', NULL, 5, N'Ləğv edildi'),
    (1096, 29, 8, 1, '2025-08-13', NULL, 10, N'Ləğv edildi'),
    (1097, 29, 16, 2, '2025-08-15', '2025-08-20', 10, N'Çatdırıldı'),
    (1098, 11, 20, 1, '2025-08-15', '2025-08-20', 5, N'Çatdırıldı'),
    (1099, 36, 14, 4, '2025-08-20', '2025-08-23', NULL, N'Çatdırıldı'),
    (1100, 37, 8, 4, '2025-08-23', '2025-08-26', 15, N'Çatdırıldı'),
    (1101, 35, 19, 4, '2025-08-24', '2025-08-28', 0, N'Çatdırıldı'),
    (1102, 23, 15, 2, '2025-09-01', '2025-09-04', 5, N'Çatdırıldı'),
    (1103, 20, 11, 1, '2025-09-01', '2025-09-04', 20, N'Çatdırıldı'),
    (1104, 26, 21, 1, '2025-09-03', NULL, NULL, N'Ləğv edildi'),
    (1105, 15, 22, 2, '2025-09-10', '2025-09-13', 20, N'Çatdırıldı'),
    (1106, 10, 3, 4, '2025-09-11', '2025-09-13', 15, N'Çatdırıldı'),
    (1107, 19, 18, 1, '2025-09-11', '2025-09-12', NULL, N'Çatdırıldı'),
    (1108, 5, 17, 5, '2025-09-19', NULL, 0, N'Ləğv edildi'),
    (1109, 19, 20, 2, '2025-09-22', '2025-09-27', 10, N'Çatdırıldı'),
    (1110, 25, 15, 4, '2025-10-01', NULL, 20, N'Ləğv edildi'),
    (1111, 20, 14, 1, '2025-10-01', '2025-10-04', 0, N'Çatdırıldı'),
    (1112, 11, 9, 2, '2025-10-10', '2025-10-11', 5, N'Çatdırıldı'),
    (1113, 19, 18, 2, '2025-10-14', '2025-10-17', 15, N'Çatdırıldı'),
    (1114, 30, 3, 5, '2025-10-14', '2025-10-15', 10, N'Çatdırıldı'),
    (1115, 30, 8, 1, '2025-10-15', NULL, 10, N'Ləğv edildi'),
    (1116, 35, 9, 1, '2025-10-15', '2025-10-16', 10, N'Çatdırıldı'),
    (1117, 25, 10, 5, '2025-10-16', '2025-10-19', 0, N'Çatdırıldı'),
    (1118, 24, 13, 2, '2025-10-17', '2025-10-21', NULL, N'Çatdırıldı'),
    (1119, 3, 20, 1, '2025-10-19', NULL, NULL, N'Ləğv edildi'),
    (1120, 26, 7, 2, '2025-10-22', '2025-10-24', NULL, N'Çatdırıldı'),
    (1121, 3, 3, 2, '2025-10-24', '2025-10-26', 15, N'Çatdırıldı'),
    (1122, 3, 10, 2, '2025-10-25', '2025-10-26', 0, N'Çatdırıldı'),
    (1123, 36, 20, 1, '2025-10-25', '2025-10-28', 0, N'Çatdırıldı'),
    (1124, 23, 6, 4, '2025-10-26', '2025-10-31', 15, N'Çatdırıldı'),
    (1125, NULL, 11, 4, '2025-10-28', '2025-10-31', 0, N'Çatdırıldı'),
    (1126, 30, 14, 3, '2025-10-28', '2025-11-02', NULL, N'Çatdırıldı'),
    (1127, 33, 5, 5, '2025-10-30', '2025-10-31', 0, N'Çatdırıldı'),
    (1128, 29, 15, 2, '2025-10-30', '2025-11-01', 0, N'Çatdırıldı'),
    (1129, 12, 22, 1, '2025-11-01', '2025-11-04', 0, N'Çatdırıldı'),
    (1130, 13, 16, 2, '2025-11-04', '2025-11-05', 0, N'Çatdırıldı'),
    (1131, 24, 12, 2, '2025-11-05', '2025-11-09', 20, N'Çatdırıldı'),
    (1132, 27, 10, 1, '2025-11-11', NULL, 5, N'Ləğv edildi'),
    (1133, 15, 14, 2, '2025-11-11', '2025-11-14', 15, N'Çatdırıldı'),
    (1134, 4, 20, 3, '2025-11-12', '2025-11-17', 5, N'Çatdırıldı'),
    (1135, 31, 11, 1, '2025-11-13', '2025-11-17', 0, N'Çatdırıldı'),
    (1136, 31, 6, 5, '2025-11-15', '2025-11-21', 20, N'Çatdırıldı'),
    (1137, 24, 23, 5, '2025-11-24', '2025-11-29', 0, N'Çatdırıldı'),
    (1138, NULL, 10, 1, '2025-11-26', '2025-12-02', 10, N'Çatdırıldı'),
    (1139, 15, 4, 1, '2025-11-29', '2025-12-02', 0, N'Çatdırıldı'),
    (1140, 5, 10, 4, '2025-12-02', '2025-12-04', 5, N'Çatdırıldı'),
    (1141, 26, 3, 3, '2025-12-07', '2025-12-12', 20, N'Çatdırıldı'),
    (1142, 11, 7, 3, '2025-12-09', '2025-12-11', 5, N'Çatdırıldı'),
    (1143, 4, 24, 1, '2025-12-10', '2025-12-11', 10, N'Çatdırıldı'),
    (1144, 31, 23, 3, '2025-12-11', NULL, 10, N'Gözləyir'),
    (1145, 29, 20, 1, '2025-12-14', '2025-12-16', NULL, N'Çatdırıldı'),
    (1146, 10, 10, 1, '2025-12-19', NULL, 0, N'Gözləyir'),
    (1147, 33, 10, 1, '2025-12-21', '2025-12-23', 5, N'Çatdırıldı'),
    (1148, 29, 7, 1, '2025-12-26', NULL, 0, N'Gözləyir'),
    (1149, 19, 6, 1, '2025-12-26', '2025-12-27', 10, N'Çatdırıldı'),
    (1150, 24, 10, 2, '2025-12-28', NULL, 15, N'Gözləyir');

GO

-- Yoxlama: sətir sayları
SELECT 'Departments' AS TableName, COUNT(*) AS RowCnt FROM Departments
UNION ALL SELECT 'Employees', COUNT(*) FROM Employees
UNION ALL SELECT 'Customers', COUNT(*) FROM Customers
UNION ALL SELECT 'Products',  COUNT(*) FROM Products
UNION ALL SELECT 'Orders',    COUNT(*) FROM Orders;



--31.Products cədvəlindən hər məhsulun adını,qiymətini və gəlirini profit sütununda göstərin.
SELECT ProductName,Price,Cost,
       Price - Cost AS Profit FROM Products;

--32.Müştərinin yaşadığı şəhərlərin sıyahısını göstərin hər şəhər yalnız bir dəfə çıxsın,şəhəri olmayanlarda çıxmasın.
SELECT DISTINCT City FROM Customers
WHERE City IS NOT NULL;

--33.2025ci ilin 3cü rübündə verilmiş və statusu çatdırıldı olan sifarişlərin OrderİD,OrderDate və Status sütünlarını göstərin.
SELECT OrderID,OrderDate,Status FROM Orders
WHERE (OrderDate BETWEEN '2025-07-01' AND '2025-09-30') AND Status = N'Çatdırıldı';

--34.Adı a hərfi ilə başlayan və şəhəri Bakı olan müştəri adı və şəhəri.
SELECT FullName,City FROM Customers
WHERE FullName LIKE N'a%' AND City = N'Bakı';

--35.Həm telefonu,həm də epoçtu olmayan müştərilərin adları:
SELECT FullName FROM Customers
WHERE Phone IS NULL AND Email IS NULL;

--36.Ən bahalı 5 məhsulun adını və qiymətini qiymətə görə azalan sıra
SELECT TOP 5 ProductName,Price FROM Products
ORDER BY Price DESC;

--37.Hər məhsul üçün adı,qiyməti və PriceGroup adlı qrup göstərin
--qiyməti 200-dən çox olan məhsul Bahalı qalanları ucuz
SELECT ProductName,Price,
       CASE
           WHEN Price > 200 THEN N'Bahalı'
           ELSE N'Ucuz'
       END AS PriceGroup
FROM Products;

--38.Hər category üzrə məhsul sayı ProductCount və orta qiymət
SELECT Category,
       COUNT(ProductID) AS ProductCount,
       CAST(AVG(Price) AS DECIMAL(10,2)) AS AvgPrice FROM Products
GROUP BY Category;

--39.5den çox olan sifariş müştərilərin CustomerİD-sini və sifariş sayını orderCount göstərin.
SELECT c.CustomerID,c.FullName,COUNT(o.OrderID) AS OrderCount FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID,c.FullName
HAVING COUNT(o.OrderID) > 5;

--40.Müştərisi məlum olan hər sifariş üçün OrderID,müştərinin adı və OrderDate
SELECT o.OrderID,c.FullName,o.OrderDate FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID;

--41.Bütün müstərilərin adını və sifariş nömrəsini göstərin. Sifarişi olmayan müştərilərin də siyahıda adı görünməlidir.
SELECT c.FullName,o.OrderID OrderID FROM Customers c
LEFT JOIN Orders o ON o.CustomerID = c.CustomerID;

--42.Hər şöbənin adını və həmin şöbədə işləyən işçi sayını göstər. işçisi olmayanlar şöbələr nəticədə olmasın.
SELECT d.DepartmentName,COUNT(e.EmployeeID) AS EmployeeCount FROM Departments d
JOIN Employees e ON e.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName;

--43.Göndərilmiş sifarişlər (ShipDate dolu olanlar) üçün OrderID,OrderDate,ShipDate və çatdırılma müddətini gün ilə (DeliveryDays) gğstərin.
SELECT OrderID,OrderDate,ShipDate,
       DATEDIFF(DAY, OrderDate, ShipDate) AS DeliveryDays FROM Orders
WHERE ShipDate IS NOT NULL;

--44.Maaşı bütün işçilərin orta maaşından yüksək olan işçilərin adını,maaşını və DepartmentİD dəyərini göstərin.
SELECT FullName,DepartmentID,Salary FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

--45.Hər kateqoriya daxilində məhsulları qiymətə görə azalan sırada nömrələyin
--Kateqoriya,məhsulun adı,qiymət və sıra nömrəsi (Rnk) göstərin.Hər kateqoriyada nömrələnmə 1-dən başlasın.
SELECT Category,ProductName,Price,
       ROW_NUMBER() OVER(PARTITION BY Category ORDER BY Price DESC) AS Rnk
FROM Products
ORDER BY Category,Rnk;