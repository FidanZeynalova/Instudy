--NULL,NULLIF,NOT IN,COALESCE,CAST

DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FullName NVARCHAR(60),
    City NVARCHAR(30),
    Phone NVARCHAR(20),
    Email NVARCHAR(60),
    RegisterDate DATE
);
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
 
DROP TABLE IF EXISTS Employees;
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FullName NVARCHAR(60),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    Bonus DECIMAL(10,2),
    HireDate DATE,
    ManagerID INT
);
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





--PRAKTIKA
--TASK 1 - Telefon nömrəsi qeyd olunmamış müştəriləri göstərin.
SELECT * FROM Customers
WHERE Phone IS NULL;
--TASK 2 - E-poçt ünvanı olan müştərilərin adını və e-poçtunu göstərin.
SELECT CustomerID,FullName,Email FROM Customers
WHERE Email IS NOT NULL;
--TASK 3 - Həm telefonu, həm də e-poçtu qeyd olunmamış müştəriləri tapın.
SELECT CustomerID,FullName,Phone,Email FROM Customers
WHERE Phone IS NULL AND Email IS NULL;
--TASK 4 - Bonusu qeyd olunmamış işçilərin adını və maaşını göstərin.
SELECT EmployeeID,FullName,Salary FROM Employees
WHERE Bonus IS NULL;
--TASK 5 - Müştərilərin adını və telefonunu göstərin. Telefonu olmayanların yerində Yoxdur sözü çıxsın.
SELECT CustomerID,FullName, 
    COALESCE(Phone,N'Yoxdur') AS Phone
FROM Customers;
--TASK 6 - Hər işçi üçün maaş və bonusun cəmini (TotalPay) göstərin. Bonusu olmayan işçinin bonusu 0 sayılsın.
SELECT EmployeeID,FullName,Salary,Bonus,
       Salary + COALESCE(Bonus,0) AS TotalPay
FROM Employees;
--TASK 7 - Neçə müştərinin telefon nömrəsi qeyd olunub?
SELECT COUNT(Phone) AS PhoneCount
FROM Customers;
--TASK 8 - Cədvəldə cəmi neçə müştəri var və onlardan neçəsinin e-poçtu qeyd olunub? Bir sorğuda iki sütunla göstərin.
SELECT COUNT(*) AS CustomerCount,
       COUNT(Email) AS EmailCount
FROM Customers;
--TASK 9 - Bonusu olan işçilərin orta bonusunu hesablayın.
SELECT AVG(Bonus) AS AvgBonus
FROM Employees
WHERE Bonus IS NOT NULL;
--TASK 10 - Hər müştəri üçün əlaqə vasitəsini göstərin: telefon varsa telefon, o yoxdursa e-poçt, ikisi də yoxdursa Əlaqə yoxdur yazılsın.
SELECT CustomerID, FullName,
       COALESCE(Phone, Email, N'Əlaqə yoxdur') AS Contact
FROM Customers;


--Home Tasks
--1. Rəhbəri olmayan işçini tapın.
SELECT EmployeeID, FullName, ManagerID
FROM Employees
WHERE ManagerID IS NULL;

--2. Telefon nömrəsi qeyd olunmuş müştəriləri göstərin.
SELECT CustomerID, FullName, Phone
FROM Customers
WHERE Phone IS NOT NULL;

--3. Telefonu qeyd olunmamış və Bakıda yaşayan müştəriləri göstərin.
SELECT CustomerID, FullName, City, Phone
FROM Customers
WHERE Phone IS NULL AND City = N'Bakı';

--4. Bonusu qeyd olunmuş işçilərin adını və bonusunu göstərin.
SELECT FullName, Bonus
FROM Employees
WHERE Bonus IS NOT NULL;

--5. Hər işçi üçün FullName, Bonus və TotalPay göstərin.
SELECT FullName, Bonus,
       Salary + COALESCE(Bonus, 0) AS TotalPay
FROM Employees;

--6. Müştərilərin adını və e-poçtunu göstərin. E-poçtu olmayanlar üçün "e-poçt yoxdur" yazılsın.
SELECT FullName,
       COALESCE(Email, N'e-poçt yoxdur') AS Email
FROM Customers;

--7. Neçə işçinin bonusu qeyd olunub?
SELECT COUNT(Bonus) AS BonusCount
FROM Employees;

--8. Bütün işçilər üzrə orta bonus (bonusu olmayan 0 sayılsın).
SELECT AVG(COALESCE(Bonus, 0)) AS AvgBonus
FROM Employees;

--9. Salary / Bonus nisbəti. Bonus 0 olarsa xəta çıxmasın, nəticə boş qalsın.
SELECT EmployeeID, FullName,
       Salary / NULLIF(Bonus, 0) AS Ratio
FROM Employees;

--10. Rəhbəri 1 nömrəli işçi olmayan bütün işçilər (rəhbəri boş olanlar da daxil).
SELECT EmployeeID, FullName, ManagerID
FROM Employees
WHERE ManagerID <> 1 OR ManagerID IS NULL;
