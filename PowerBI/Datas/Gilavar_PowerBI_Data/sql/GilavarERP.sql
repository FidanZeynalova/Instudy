/*
  Gilavar Elektronika - ERP verilənlər bazası (SQL Server, fiktiv data)
  40-cı dərs: Power BI-ı verilənlər bazasına qoşmaq üçün.
  İstifadə: faylı SSMS-də aç və F5 bas (SQL Server 2016 və ya daha yeni).
  Power BI: Get Data > SQL Server > Server: localhost (Express: .\SQLEXPRESS), Database: GilavarERP
*/
SET NOCOUNT ON;
GO
IF DB_ID(N'GilavarERP') IS NULL
    CREATE DATABASE GilavarERP;
GO
USE GilavarERP;
GO
DROP TABLE IF EXISTS dbo.Stores;
DROP TABLE IF EXISTS dbo.Suppliers;
GO
CREATE TABLE dbo.Stores (
    StoreID    VARCHAR(5)    NOT NULL PRIMARY KEY,
    StoreName  NVARCHAR(60)  NOT NULL,
    StoreType  NVARCHAR(20)  NOT NULL,
    City       NVARCHAR(40)  NOT NULL,
    Region     NVARCHAR(40)  NOT NULL,
    OpenDate   DATE          NOT NULL,
    AreaSqM    INT           NULL,
    Latitude   DECIMAL(9, 6) NULL,
    Longitude  DECIMAL(9, 6) NULL
);
INSERT INTO dbo.Stores (StoreID, StoreName, StoreType, City, Region, OpenDate, AreaSqM, Latitude, Longitude) VALUES
(N'S01', N'Gilavar 28 May', N'Fiziki', N'Bakı', N'Bakı', '2018-03-15', 420, 40.3803, 49.8486),
(N'S02', N'Gilavar Gənclik', N'Fiziki', N'Bakı', N'Bakı', '2019-09-01', 380, 40.4003, 49.8513),
(N'S03', N'Gilavar Nərimanov', N'Fiziki', N'Bakı', N'Bakı', '2020-11-20', 350, 40.4026, 49.8705),
(N'S04', N'Gilavar Yasamal', N'Fiziki', N'Bakı', N'Bakı', '2021-05-10', 300, 40.3853, 49.8125),
(N'S05', N'Gilavar Sumqayıt', N'Fiziki', N'Sumqayıt', N'Abşeron', '2020-02-05', 320, 40.5897, 49.6686),
(N'S06', N'Gilavar Gəncə', N'Fiziki', N'Gəncə', N'Qərb', '2021-10-01', 340, 40.6828, 46.3606),
(N'S07', N'Gilavar Mingəçevir', N'Fiziki', N'Mingəçevir', N'Mərkəz', '2022-04-18', 250, 40.7703, 47.0496),
(N'S08', N'Gilavar Lənkəran', N'Fiziki', N'Lənkəran', N'Cənub', '2023-06-12', 230, 38.7529, 48.8475),
(N'S09', N'Gilavar Onlayn', N'Onlayn', N'Bakı', N'Onlayn', '2020-04-01', NULL, NULL, NULL);
GO
CREATE TABLE dbo.Suppliers (
    SupplierID       VARCHAR(5)    NOT NULL PRIMARY KEY,
    SupplierName     NVARCHAR(80)  NOT NULL,
    Country          NVARCHAR(40)  NOT NULL,
    PaymentTermsDays INT           NOT NULL
);
INSERT INTO dbo.Suppliers (SupplierID, SupplierName, Country, PaymentTermsDays) VALUES
(N'SP01', N'Xəzər IT Distribyusiya', N'Azərbaycan', 30),
(N'SP02', N'Anadolu Tech İthalat', N'Türkiyə', 45),
(N'SP03', N'Gulf Devices Trading', N'BƏƏ', 30),
(N'SP04', N'EuroHome Handel GmbH', N'Almaniya', 60),
(N'SP05', N'Shenzhen AsiaLink Co.', N'Çin', 45),
(N'SP06', N'Warszawa Digital Sp.', N'Polşa', 60);
GO
SELECT * FROM dbo.Stores;
SELECT * FROM dbo.Suppliers;
