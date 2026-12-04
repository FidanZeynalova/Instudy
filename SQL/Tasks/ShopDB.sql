IF DB_ID('ShopDB') IS NULL
    CREATE DATABASE ShopDB;
GO
USE ShopDB;
GO
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;
GO

SELECT * FROM Orders;
GO

CREATE TABLE Customers (
    CustomerID   INT            PRIMARY KEY,
    FullName     NVARCHAR(100)  NOT NULL,
    City         NVARCHAR(50),
    Phone        VARCHAR(20),
    Email        VARCHAR(100),
    BirthDate    DATE,
    RegisterDate DATE           NOT NULL
);

CREATE TABLE Products (
    ProductID    INT            PRIMARY KEY,
    SKU          VARCHAR(20)    NOT NULL UNIQUE,
    ProductName  NVARCHAR(100)  NOT NULL,
    Category     NVARCHAR(30)   NOT NULL,
    Price        DECIMAL(10,2)  NOT NULL CHECK (Price > 0),
    Cost         DECIMAL(10,2),
    Stock        INT            NOT NULL DEFAULT 0 CHECK (Stock >= 0)
);

CREATE TABLE Orders (
    OrderID      INT            PRIMARY KEY,
    CustomerID   INT            NOT NULL REFERENCES Customers(CustomerID),
    ProductID    INT            NOT NULL REFERENCES Products(ProductID),
    Quantity     INT            NOT NULL CHECK (Quantity > 0),
    UnitPrice    DECIMAL(10,2)  NOT NULL,
    DiscountPct  INT            CHECK (DiscountPct BETWEEN 0 AND 100),
    OrderDate    DATE           NOT NULL,
    ShipDate     DATE,
    DeliveryDate DATE,
    Status       NVARCHAR(20)   NOT NULL DEFAULT N'Gözləyir',
    PaymentType  NVARCHAR(10),
    Rating       INT            CHECK (Rating BETWEEN 1 AND 5)
);
GO

INSERT INTO Customers
    (CustomerID, FullName, City, Phone, Email, BirthDate, RegisterDate)
VALUES
(1,  N'Əli Məmmədov',     N'Bakı',       '0501234567',        'ali.mammadov@mail.az',    '1998-12-15', '2025-01-10'),
(2,  N'Leyla Həsənova',   N'Gəncə',      '+994557654321',     'LEYLA.H@GMAIL.COM',       '2001-03-22', '2025-03-05'),
(3,  N'Rəşad Quliyev',    N'Sumqayıt',   NULL,                'rashad@mail.az',          '1990-11-30', '2025-06-18'),
(4,  N'  Nigar Əliyeva ', N'Bakı',       '051-654-32-10',     NULL,                      '2008-12-02', '2025-12-31'),
(5,  N'Tural Rəhimov',    N'Gəncə',      '',                  'tural.gmail.com',         NULL,         '2026-01-15'),
(6,  N'Aysel Hüseynova',  NULL,          '0709876543',        'aysel@gmail.com',         '2004-02-29', '2026-02-14'),
(7,  N'Murad Əhmədov',    N'Bakı',       '502221100',         NULL,                      '1985-07-07', '2026-03-01'),
(8,  N'Günel Səfərova',   N'Mingəçevir', '0775553322',        'gunel.s@yahoo.com',       '1999-12-01', '2026-04-20'),
(9,  N'Elvin Kərimov',    N'Lənkəran',   NULL,                NULL,                      '1995-05-19', '2026-05-05'),
(10, N'Səbinə Abbasova',  N'Bakı',       '0559998877',        'sabina.abbasova@mail.az', '2000-08-08', '2026-06-30'),
(11, N'Orxan Nəbiyev',    N'Şəki',       '+994 50 333 22 11', 'orxan@company.az',        '1992-12-25', '2026-07-11'),
(12, N'Fidan Qasımova',   N'',           '0708887766',        'fidan_q@gmail.com',       '2003-10-10', '2026-09-09'),
(13, N'Kamran İsmayılov', N'Sumqayıt',   '0102345678',        'kamran@mail.az',          NULL,         '2026-10-01'),
(14, N'Zəhra Vəliyeva',   N'Gəncə',      '0516667788',        '@mail.az',                '1997-01-10', '2026-11-15');

INSERT INTO Products
    (ProductID, SKU, ProductName, Category, Price, Cost, Stock)
VALUES
(1,  'NB-LEN-001', N'Noutbuk Lenovo IdeaPad', N'Kompüter', 1450.00, 1200.00,   7),
(2,  'NB-HP-014',  N'Noutbuk HP Pavilion',    N'Kompüter', 1600.00, 1580.00,   0),
(3,  'PH-SAM-102', N'Telefon Samsung A55',    N'Mobil',     850.00,  700.00,  25),
(4,  'PH-APL-15',  N'Telefon iPhone 15',      N'Mobil',    1999.00,    NULL,   4),
(5,  'AC-LOG-77',  N'Mouse Logitech',         N'Aksesuar',   35.00,   18.00, 120),
(6,  'AC-LOG-9',   N'Klaviatura Logitech',    N'Aksesuar',   75.00,   80.00,  40),
(7,  'AC-JBL-3',   N'Qulaqlıq JBL',           N'Aksesuar',  120.00,   70.00,   3),
(8,  'MN-DEL-24',  N'Monitor Dell 24',        N'Kompüter',  420.00,  330.00,  12),
(9,  'OF-CAN-510', N'Printer Canon',          N'Ofis',      310.00,    NULL,   0),
(10, 'TB-XIA-6',   N'Planşet Xiaomi Pad 6',   N'Mobil',     690.00,  600.00,   9),
(11, 'AC-BAS-150', N'Powerbank Baseus',       N'Aksesuar',   55.00,    0.00,  60),
(12, 'OF-HP-205',  N'Skaner HP',              N'Ofis',      260.00,  210.00,   5),
(13, 'AC-LOG-150', N'Mouse pad Logitech',     N'Aksesuar',   12.00,   11.20, 200);

INSERT INTO Orders
    (OrderID, CustomerID, ProductID, Quantity, UnitPrice, DiscountPct,
     OrderDate, ShipDate, DeliveryDate, Status, PaymentType, Rating)
VALUES
(1001,  1,  1,  1, 1450.00,    0, '2026-08-03', '2026-08-04', '2026-08-07', N'Çatdırılıb',  N'Kart',   5),
(1002,  2,  5,  3,   35.00, NULL, '2026-08-12', '2026-08-13', '2026-08-20', N'Çatdırılıb',  N'Nağd',   3),
(1003,  3,  3,  1,  850.00,   10, '2026-08-25', NULL,         NULL,         N'Ləğv edilib', N'Kart',   NULL),
(1004,  4,  7,  2,  120.00,    5, '2026-08-31', '2026-09-01', '2026-09-03', N'Çatdırılıb',  NULL,      NULL),
(1005,  1,  8,  3,  420.00,   15, '2026-09-02', '2026-09-04', '2026-09-06', N'Çatdırılıb',  N'Kredit', 4),
(1006,  5,  4,  1, 1999.00, NULL, '2026-09-05', '2026-09-10', '2026-09-14', N'Çatdırılıb',  N'Nağd',   2),
(1007,  6,  6,  5,   75.00,   20, '2026-09-09', '2026-09-09', '2026-09-11', N'Çatdırılıb',  N'Kart',   5),
(1008,  7,  2,  1, 1600.00,    0, '2026-09-15', '2026-09-14', '2026-09-18', N'Çatdırılıb',  N'Kredit', 4),
(1009,  8,  5, 10,   35.00,   25, '2026-09-21', '2026-09-22', NULL,         N'Ləğv edilib', N'Kart',   NULL),
(1010,  2, 10,  1,  690.00, NULL, '2026-09-28', '2026-10-01', '2026-10-05', N'Çatdırılıb',  N'Kart',   NULL),
(1011, 10, 11,  4,   55.00,    0, '2026-09-30', NULL,         NULL,         N'Gözləyir',    NULL,      NULL),
(1012, 11,  3,  2,  850.00,    5, '2026-10-01', '2026-10-02', NULL,         N'Çatdırılıb',  N'Nağd',   NULL),
(1013,  1,  7,  1,  120.00,    0, '2026-10-04', '2026-10-05', '2026-10-06', N'Çatdırılıb',  N'Kart',   5),
(1014,  4,  1,  2, 1450.00,   12, '2026-10-08', '2026-10-09', '2026-10-13', N'Çatdırılıb',  N'Kredit', 4),
(1015, 13, 12,  1,  260.00, NULL, '2026-10-11', '2026-10-15', '2026-10-19', N'Çatdırılıb',  N'Nağd',   3),
(1016,  6, 13,  6,   12.00,    0, '2026-10-17', '2026-10-18', '2026-10-17', N'Çatdırılıb',  N'Kart',   4),
(1017, 10,  4,  1, 1999.00,    8, '2026-10-22', NULL,         NULL,         N'Ləğv edilib', N'Kredit', 1),
(1018,  3,  8,  1,  420.00, NULL, '2026-10-27', '2026-10-28', '2026-11-02', N'Çatdırılıb',  NULL,      5),
(1019, 14,  5,  2,   35.00,    0, '2026-10-31', '2026-11-02', '2026-11-04', N'Çatdırılıb',  N'Nağd',   NULL),
(1020,  7,  3,  3,  850.00,   20, '2026-11-03', '2026-11-04', '2026-11-07', N'Çatdırılıb',  N'Nağd',   4),
(1021,  2,  6,  1,   75.00, NULL, '2026-11-08', NULL,         NULL,         N'Gözləyir',    N'Kart',   NULL),
(1022,  8,  1,  1, 1450.00,    0, '2026-11-12', '2026-11-13', NULL,         N'Göndərilib',  N'Nağd',   NULL),
(1023, 11, 10,  2,  690.00,   10, '2026-11-15', '2026-11-16', '2026-11-19', N'Çatdırılıb',  N'Kredit', 5),
(1024,  5,  7,  4,  120.00,   30, '2026-11-18', '2026-11-25', '2026-11-29', N'Çatdırılıb',  N'Kart',   2),
(1025,  1,  3,  1,  850.00, NULL, '2026-11-21', '2026-11-22', NULL,         N'Gözləyir',    N'Kart',   NULL),
(1026, 13,  2,  1, 1600.00,    5, '2026-11-24', NULL,         NULL,         N'Ləğv edilib', N'Nağd',   NULL),
(1027,  4, 11,  2,   55.00,    0, '2026-11-26', '2026-11-27', NULL,         N'Göndərilib',  NULL,      NULL),
(1028, 10,  8,  2,  420.00, NULL, '2026-11-27', '2026-11-28', '2026-11-30', N'Çatdırılıb',  N'Kart',   4),
(1029,  6,  4,  1, 1999.00,    0, '2026-11-29', NULL,         NULL,         N'Gözləyir',    N'Kredit', NULL),
(1030, 14, 12,  2,  260.00,   15, '2026-11-30', NULL,         NULL,         N'Gözləyir',    NULL,      NULL);
GO


--A. Marketinq: müştəri bazası

--Tapşırıq 1. Əlaqə siyahısı   ★★
--Marketinq kampaniyası üçün bütün müştərilərin siyahısı hazırlanmalıdır.
--•	CleanName: adın əvvəlində və sonunda artıq boşluq olmamalıdır.
--•	CityName: şəhər daxil edilməyibsə və ya boşdursa, "Naməlum".
--•	Contact: istifadə edilə bilən telefon varsa telefon, yoxdursa düzgün e-poçt, o da yoxdursa "Əlaqə yoxdur".
--•	ContactType: Telefon / Email / Yoxdur.
--Düzgün e-poçt: @ işarəsindən əvvəl ən azı 1 simvol var və @ işarəsindən sonra nöqtə var.
--Sıralama: əlaqəsi olmayanlar ən yuxarıda, sonra ada görə əlifba sırası.

--Tapşırıq 2. Telefon nömrələrinin standartlaşdırılması   ★★★

--Nömrələr bazaya müxtəlif formatlarda yazılıb. Hər müştəri üçün CustomerID, Phone (olduğu kimi), StdPhone və Operator göstərin.
--•	StdPhone: +994XXXXXXXXX formatı (13 simvol).
--•	Nömrə yoxdursa, StdPhone boş (NULL) qalmalıdır, tək "+994" yazılmamalıdır.
--•	Operator kodu +994-dən sonrakı 2 rəqəmdir: 50, 51, 10 - Azercell; 55, 99 - Bakcell; 70, 77 - Nar; qalanları - Digər; nömrə yoxdursa - "Nömrə yoxdur".
--Cədvəldəki data dəyişdirilmir. Bir sorğu bütün formatlar üçün işləməlidir.


--Tapşırıq 3. Yaş seqmentləri   ★★★

--Hesabat tarixinə hər müştərinin tam yaşını tapın. Ad günü həmin il hələ çatmayıbsa, o il yaşa daxil edilmir.
--Sütunlar: FullName, BirthDate, Age, Segment
--Segment: 18-dən kiçik - "Yetkin deyil"; "18-25"; "26-35"; "36+"; doğum tarixi yoxdursa - "Məlum deyil".
--Sıralama: ən gəncdən ən yaşlıya; doğum tarixi məlum olmayanlar sonda.


--Tapşırıq 4. E-poçt domenləri   ★★

--IT şöbəsi müştərilərin hansı poçt xidmətlərindən istifadə etdiyini soruşur. Yalnız düzgün e-poçtlar (1-ci tapşırıqdakı tərif) nəzərə alınır.
--Sütunlar: Domain (kiçik hərflərlə), Zone
--Zone: domen .az ilə bitirsə "Yerli", əks halda "Xarici". Hər domen yalnız bir dəfə görünməlidir. Sıralama: domen üzrə əlifba.


--Tapşırıq 5. Yaxınlaşan ad günləri   ★★★

--Hesabat tarixindən (həmin gün daxil) sonrakı 45 gün ərzində ad günü olan müştəriləri tapın. İlin dəyişməsini nəzərə alın.
--Sütunlar: FullName, NextBirthday, DaysLeft, TurningAge (neçə yaşı olacaq)
--Ən yaxın ad günü yuxarıda.


--B. Anbar və kataloq


--Tapşırıq 6. Mənfəətlilik hesabatı   ★★★

--Sütunlar: ProductName, Price, Cost, Profit, MarkupPct, MarginStatus
--Profit = satış qiyməti - maya dəyəri. MarkupPct = mənfəətin maya dəyərinə faizlə nisbəti (1 onluq rəqəm).
--MarginStatus (yuxarıdan aşağı yoxlanılır):
--•	maya dəyəri yoxdursa - "Maya dəyəri yoxdur"
--•	maya dəyəri 0-dırsa - "Hesablanmır"
--•	faiz mənfidirsə - "Zərər"
--•	faiz 15-dən azdırsa - "Aşağı"
--•	faiz 15-50 aralığındadırsa (hər ikisi daxil) - "Normal"
--•	qalanları - "Yüksək"
--Sorğu xəta verməməlidir. Sıralama: ən aşağı faizdən yuxarıya; faizi hesablanmayanlar ən sonda.


--Tapşırıq 7. SKU kodunun parçalanması   ★★★

--SKU "KATEQORİYA-BREND-NÖMRƏ" formatındadır (məsələn, AC-LOG-77). Hissələrin uzunluğu fərqli ola bilər.
--Sütunlar: SKU, CategoryCode, BrandCode, SerialNo (ədəd kimi)
--Sıralama: brend üzrə əlifba, brend daxilində nömrə üzrə kiçikdən böyüyə.


--Tapşırıq 8. Anbar qutuları   ★★

--Stokda olan hər məhsul 6-lıq qutulara yığılır.
--Sütunlar: ProductName, Stock, FullBoxes, Leftover, TotalBoxes, EmptySlots, StockValue
--•	FullBoxes: tam dolu qutuların sayı.
--•	Leftover: tam qutulara sığmayan ədəd.
--•	TotalBoxes: natamam qutu ilə birlikdə lazım olan qutu sayı.
--•	EmptySlots: sonuncu qutuda qalan boş yer.
--•	StockValue: stok x maya dəyəri; maya dəyəri yoxdursa və ya 0-dırsa, satış qiymətinin 70%-i götürülür.
--Sıralama: StockValue böyükdən kiçiyə.


--Tapşırıq 9. Kataloqun 3-cü səhifəsi   ★★★

--Saytda hər səhifədə 4 məhsul göstərilir. Sıra qaydası:
--1)	stokda olanlar əvvəl, bitənlər sonda;
--2)	kateqoriya sırası: Mobil, Kompüter, Aksesuar, Ofis;
--3)	eyni kateqoriyada bahadan ucuza.
--Yalnız 3-cü səhifəni göstərin: ProductName, Category, Price, Availability (stok 0 - "Bitib", 5-dən az - "Son ədədlər", qalanı - "Stokda").


--C. Satış, logistika və maliyyə


--Tapşırıq 10. Xalis satış   ★★

--2026-cı ilin oktyabr və noyabr aylarında verilmiş, ləğv edilməmiş və xalis məbləği 500 AZN-dən çox olan sifarişlər.
--Sütunlar: OrderID, OrderDate, GrossAmount, DiscountAmount, NetAmount (2 onluq)
--Endirim yazılmayıbsa, endirim yoxdur. Ən böyük xalis məbləğ yuxarıda.


--Tapşırıq 11. Risk yoxlaması   ★★★

--Aşağıdakı sifarişlər yoxlanışa göndərilir:
--1)	endirimi 20% və daha çox olan bütün sifarişlər (statusdan asılı olmayaraq);
--2)	ləğv edilməmiş və ödəniş növü qeyd olunmamış sifarişlər;
--3)	ləğv edilməmiş, nağd ödənişli və brutto məbləği 1000 AZN-dən çox olan sifarişlər.
--Hər sifariş bir dəfə görünür. Sütunlar: OrderID, Status, PaymentType, DiscountPct, GrossAmount, Reason.
--Reason: "Yüksək endirim", "Ödəniş növü yoxdur" və ya "Böyük nağd ödəniş". Sifariş bir neçə qaydaya düşürsə, siyahıda birinci gələn yazılır.

--TEST COMMIT-BU SILINECEK