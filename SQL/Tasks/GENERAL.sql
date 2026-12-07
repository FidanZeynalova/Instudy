--USE SecondDB

DROP TABLE IF EXISTS ORDERS;
DROP TABLE IF EXISTS PRODUCTS;
DROP TABLE IF EXISTS CUSTOMERS;
DROP TABLE IF EXISTS EMPLOYEES;
DROP TABLE IF EXISTS DEPARTMENTS;

CREATE TABLE DEPARTMENTS (
    DEPARTMENT_ID   INT PRIMARY KEY,
    DEPARTMENT_NAME VARCHAR(50) NOT NULL,
    CITY            VARCHAR(50)
);

CREATE TABLE EMPLOYEES (
    EMPLOYEE_ID   INT PRIMARY KEY,
    FIRST_NAME    VARCHAR(50) NOT NULL,
    LAST_NAME     VARCHAR(50) NOT NULL,
    EMAIL         VARCHAR(100),
    DEPARTMENT_ID INT,
    SALARY        DECIMAL(10,2) NOT NULL,
    HIRE_DATE     DATE NOT NULL,
    PHONE         VARCHAR(20)
);

CREATE TABLE CUSTOMERS (
    CUSTOMER_ID       INT PRIMARY KEY,
    FULL_NAME         VARCHAR(100) NOT NULL,
    CITY              VARCHAR(50),
    EMAIL             VARCHAR(100),
    REGISTRATION_DATE DATE NOT NULL
);

CREATE TABLE PRODUCTS (
    PRODUCT_ID     INT PRIMARY KEY,
    PRODUCT_NAME   VARCHAR(100) NOT NULL,
    CATEGORY       VARCHAR(50) NOT NULL,
    PRICE          DECIMAL(10,2) NOT NULL,
    STOCK_QUANTITY INT NOT NULL
);

CREATE TABLE ORDERS (
    ORDER_ID    INT PRIMARY KEY,
    CUSTOMER_ID INT NOT NULL,
    PRODUCT_ID  INT NOT NULL,
    QUANTITY    INT NOT NULL,
    ORDER_DATE  DATE NOT NULL,
    STATUS      VARCHAR(20) NOT NULL,
    DISCOUNT    DECIMAL(5,2)
);

INSERT INTO DEPARTMENTS VALUES
(1,'IT','Baku'),
(2,'HR','Baku'),
(3,'Sales','Ganja'),
(4,'Finance','Baku'),
(5,'Marketing','Sumgait');

INSERT INTO EMPLOYEES VALUES
(1,'Aysel','Mammadova','aysel@company.az',1,3200,'2019-03-15','050-111-11-11'),
(2,'Elvin','Aliyev','elvin@company.az',1,2800,'2020-07-01',NULL),
(3,'Nigar','Huseynova',NULL,2,1800,'2021-01-10','055-222-22-22'),
(4,'Rashad','Hasanov','rashad@company.az',3,2200,'2018-11-20','070-333-33-33'),
(5,'Leyla','Guliyeva','leyla@company.az',3,2400,'2022-02-14',NULL),
(6,'Tural','Ismayilov','tural@company.az',4,3500,'2017-05-05','051-444-44-44'),
(7,'Samira','Aslanova',NULL,4,3100,'2019-09-09',NULL),
(8,'Kamran','Rzayev','kamran@company.az',1,4000,'2016-04-18','050-555-55-55'),
(9,'Gunel','Abdullayeva','gunel@company.az',5,2000,'2023-03-03','077-666-66-66'),
(10,'Orkhan','Mustafayev','orkhan@company.az',NULL,2600,'2021-06-25',NULL),
(11,'Aynur','Karimova','aynur@gmail.com',3,2100,'2020-12-12','055-777-77-77'),
(12,'Vugar','Najafov','vugar@company.az',5,1900,'2022-10-10','070-888-88-88');

INSERT INTO CUSTOMERS VALUES
(1,'Anar Safarov','Baku','anar@mail.az','2022-01-05'),
(2,'Sevda Ahmadova','Ganja',NULL,'2022-03-12'),
(3,'Murad Valiyev','Sumgait','murad@mail.az','2022-06-20'),
(4,'Aytan Bagirova','Baku','aytan@gmail.com','2023-01-15'),
(5,'Zaur Qasimov','Mingachevir',NULL,'2023-02-28'),
(6,'Fidan Rustamova','Baku','fidan@gmail.com','2023-05-10'),
(7,'Ilkin Jafarov','Ganja','ilkin@mail.az','2023-08-01'),
(8,'Nargiz Hajiyeva','Sheki','nargiz@gmail.com','2023-09-17');

INSERT INTO PRODUCTS VALUES
(1,'Laptop','Electronics',1500,25),
(2,'Smartphone','Electronics',900,60),
(3,'Headphones','Electronics',120,150),
(4,'Office Chair','Furniture',250,40),
(5,'Desk','Furniture',400,30),
(6,'Notebook','Stationery',3,500),
(7,'Pen','Stationery',1,1000),
(8,'Monitor','Electronics',450,35),
(9,'Bookshelf','Furniture',180,20),
(10,'Marker','Stationery',2,0);

INSERT INTO ORDERS VALUES
(1,1,1,1,'2023-01-10','Completed',NULL),
(2,1,3,2,'2023-02-15','Completed',10),
(3,2,2,1,'2023-03-20','Completed',NULL),
(4,3,4,2,'2023-04-05','Cancelled',NULL),
(5,4,6,10,'2023-05-12','Completed',5),
(6,4,7,50,'2023-05-12','Completed',NULL),
(7,5,5,1,'2023-06-18','Pending',NULL),
(8,6,8,2,'2023-07-22','Completed',15),
(9,6,1,1,'2023-08-30','Completed',NULL),
(10,7,9,3,'2023-09-14','Pending',NULL),
(11,8,2,2,'2023-10-02','Completed',10),
(12,3,3,4,'2023-10-25','Completed',NULL),
(13,1,5,1,'2023-11-11','Cancelled',NULL),
(14,2,6,20,'2023-11-20','Completed',NULL),
(15,5,10,100,'2023-12-01','Completed',5);


-- 1.  EMPLOYEES cədvəlindən bütün işçilərin ad və soyadını göstər.
SELECT EMPLOYEE_ID,FIRST_NAME,LAST_NAME FROM EMPLOYEES;
-- 2.  FIRST_NAME və LAST_NAME sütunlarını AD və SOYAD alias-ı ilə göstər.
SELECT FIRST_NAME AS AD,LAST_NAME AS SOYAD FROM EMPLOYEES;
-- 3.  İşçilərin illik maaşını (SALARY * 12) ILLIK_MAAS adı ilə göstər.
SELECT  EMPLOYEE_ID,FIRST_NAME,LAST_NAME,SALARY,
        SALARY * 12 AS ILLIK_MAAS FROM EMPLOYEES;
-- 4.  Məhsulların unikal kateqoriyalarını çıxar (DISTINCT).
SELECT DISTINCT CATEGORY FROM PRODUCTS;
-- 5.  Müştərilərin yaşadığı unikal şəhərləri əlifba sırası ilə göstər.
SELECT DISTINCT CITY FROM CUSTOMERS
ORDER BY CITY;
-- 6.  Ən yüksək maaşlı 3 işçini göstər (SQL Server-də TOP işlət).
SELECT TOP 3 * FROM EMPLOYEES
ORDER BY SALARY DESC;
-- 7.  Maaşı 3000-dən yuxarı olan işçiləri tap.
SELECT * FROM EMPLOYEES
WHERE SALARY > 3000;
-- 8.  DEPARTMENT_ID = 1 və maaşı 3000-dən az olan işçiləri tap.
SELECT * FROM EMPLOYEES
WHERE DEPARTMENT_ID = 1 AND SALARY < 3000;
-- 9.  Qiyməti 100-dən az VƏ YA 1000-dən çox olan məhsulları göstər.
SELECT * FROM PRODUCTS
WHERE PRICE < 100 OR PRICE > 1000;
-- 10. Statusu 'Completed' olan və miqdarı 5-dən böyük sifarişləri tap.
SELECT * FROM ORDERS
WHERE STATUS = 'Completed' AND QUANTITY > 5;
-- 11. 'Baku' və 'Ganja' şəhərlərindəki müştəriləri IN ilə tap.
SELECT * FROM CUSTOMERS
WHERE CITY IN ('Baku','Ganja');
-- 12. Kateqoriyası 'Electronics' və 'Furniture' olmayan məhsullar
SELECT * FROM PRODUCTS
WHERE CATEGORY NOT IN('Electronics','Furniture');
-- 13. Maaşı 2000 ilə 3000 arasında olan işçilər.
SELECT * FROM EMPLOYEES
WHERE SALARY BETWEEN 2000 AND 3000;
-- 14. 2023-05-01 ilə 2023-09-30 arasında verilmiş sifarişləri tap.
SELECT * FROM ORDERS
WHERE ORDER_DATE BETWEEN '2023-05-01' AND '2023-09-30';
-- 15. Statusu 'Cancelled' və ya 'Pending' olmayan sifarişlər.
SELECT * FROM ORDERS
WHERE STATUS NOT IN ('Cancelled','Pending');
-- 16. Adı 'A' hərfi ilə başlayan işçiləri tap.
SELECT * FROM EMPLOYEES
WHERE FIRST_NAME LIKE 'A%';
-- 17. Soyadı 'ov' ilə bitən işçiləri tap.
SELECT * FROM EMPLOYEES
WHERE LAST_NAME LIKE '%ov';
-- 18. Email-i 'gmail' sözünü ehtiva edən müştəriləri tap.
SELECT * FROM CUSTOMERS
WHERE EMAIL LIKE '%gmail%';
-- 19. Adı düz 5 hərfdən ibarət olan işçiləri tap.
SELECT * FROM EMPLOYEES
WHERE FIRST_NAME LIKE '_____';
-- 20. Adında 'o' hərfi olan, amma 'N' ilə başlamayan məhsulları tap.
SELECT * FROM PRODUCTS
WHERE PRODUCT_NAME LIKE '%O%' AND PRODUCT_NAME NOT LIKE 'N%';
-- 21. Email-i olmayan (NULL) işçiləri tap.
SELECT * FROM EMPLOYEES
WHERE EMAIL IS NULL;
-- 22. Telefon nömrəsi olan işçiləri
SELECT * FROM EMPLOYEES
WHERE PHONE IS NOT NULL;
-- 23. Endirimi olan sifarişləri göstər.
SELECT * FROM ORDERS
WHERE DISCOUNT > 0;
WHERE DISCOUNT IS NOT NULL;
-- 24. Hansı işçilərin həm email-i, həm də telefonu yoxdur?
SELECT * FROM EMPLOYEES
WHERE EMAIL IS NULL AND PHONE IS NULL;
-- 25. Heç bir şöbəyə aid olmayan (DEPARTMENT_ID NULL) işçini tap.
SELECT * FROM EMPLOYEES
WHERE DEPARTMENT_ID IS NULL;
-- 26. TƏLƏ SUAL: WHERE DEPARTMENT_ID NOT IN (1, 2, NULL) yazsan nəticə nə olacaq və niyə?
SELECT * FROM EMPLOYEES
WHERE DEPARTMENT_ID NOT IN (1,2,NULL);
-- 27. Cəmi neçə işçi var? 
SELECT COUNT(EMPLOYEE_ID) AS EmployeesCount FROM EMPLOYEES;
-- 28. Orta, minimum və maksimum maaşı bir sorğuda ORTA_MAAS, MIN_MAAS, MAX_MAAS ilə göstər.
SELECT MIN(SALARY) AS MIN_MAAS,
       MAX(SALARY) AS MAX_MAAS,
       AVG(SALARY) AS ORTA_MAAS FROM EMPLOYEES;
-- 29. Bütün işçilərə ödənilən ümumi maaş məbləği nə qədərdir?
SELECT SUM(SALARY) AS GeneralSalary FROM EMPLOYEES;
-- 30. COUNT(*), COUNT(EMAIL) və COUNT(PHONE) fərqini göstər.
SELECT COUNT(*) AS GENERAL,
       COUNT(EMAIL) AS GeneralEmail,
       COUNT(PHONE) AS GeneralPhone FROM EMPLOYEES;
-- 31. Neçə unikal şəhərdə müştəri var?
SELECT COUNT(DISTINCT CITY) FROM CUSTOMERS;
-- 32. Orta endirim faizini tap. AVG(DISCOUNT) ilə NULL-ların təsirini izah et.
SELECT AVG(DISCOUNT) AS NONULLDISCOUNT,
       AVG(COALESCE(DISCOUNT,0)) AS INSTEADNULLZERO, 
       COUNT (*) AS GENERALCOUNT,
       COUNT(DISCOUNT) AS GENERALDISCOUNT FROM ORDERS;
-- 33. 'Completed' sifarişlərin ümumi satılan miqdarını tap
SELECT SUM(CASE
       WHEN STATUS = N'Completed'
       THEN QUANTITY ELSE 0  END) AS GENERALCOUNT 
FROM ORDERS;
-- 34. Ən ucuz və ən bahalı məhsulun qiymətini göstər (MIN, MAX).
SELECT MIN(PRICE) AS MINPRICE,
       MAX(PRICE) AS MAXPRICE
FROM PRODUCTS;
-- 35. 'Electronics' kateqoriyasında neçə məhsul var və orta qiymət nə qədərdir?
SELECT COUNT(CASE
       WHEN CATEGORY = 'Electronics'
       THEN 1 END) AS ELECTRONICSCOUNT,
       AVG(CASE
       WHEN CATEGORY = 'Electronics'
       THEN PRICE END) AS ELECTRONICSAVG
FROM PRODUCTS;
SELECT COUNT(CATEGORY) AS ELECTRONICSCOUNT,
       AVG(PRICE) AS ELECTRONICSAVG FROM PRODUCTS
WHERE CATEGORY = 'Electronics';
-- 36. Hər DEPARTMENT_ID üzrə işçi sayını göstər.
SELECT DEPARTMENT_ID,
       COUNT(EMPLOYEE_ID) AS COUNTEMPLOYEE FROM EMPLOYEES
       GROUP BY DEPARTMENT_ID;
-- 37. Hər şöbə üzrə orta maaşı hesabla, orta maaşa görə azalan sırala.
SELECT DEPARTMENT_ID,
       AVG(SALARY) AS AVGSALARY FROM EMPLOYEES
       GROUP BY DEPARTMENT_ID 
       ORDER BY AVGSALARY DESC;
-- 38. Hər kateqoriya üzrə məhsul sayı, orta qiymət və ümumi stoku göstər.
SELECT CATEGORY,
       COUNT(PRODUCT_ID) AS COUNTPRODUCTS,
       AVG(PRICE) AS PRODUCTSPRICE,
       SUM(STOCK_QUANTITY) AS STOCKCOUNT FROM PRODUCTS
GROUP BY CATEGORY;
-- 39. Hər status üzrə sifariş sayını tap.
SELECT STATUS,
       COUNT(ORDER_ID) AS COUNTORDER FROM ORDERS
GROUP BY STATUS;
-- 40. Hər müştərinin (CUSTOMER_ID) neçə sifariş verdiyini tap.
SELECT CUSTOMER_ID,
       COUNT(QUANTITY) AS QUANTITYCOUNT FROM ORDERS
GROUP BY CUSTOMER_ID;
-- 41. Ən azı 2 işçisi olan şöbələri HAVING ilə tap.
SELECT DEPARTMENT_ID,
       COUNT(EMPLOYEE_ID) AS EMPLOYEECOUNT FROM EMPLOYEES
GROUP BY DEPARTMENT_ID
HAVING COUNT(EMPLOYEE_ID) >= 2;
-- 42. Orta maaşı 2500-dən çox olan şöbələri tap.
SELECT DEPARTMENT_ID,AVG(SALARY) AS AVGSALARY FROM EMPLOYEES
GROUP BY DEPARTMENT_ID
HAVING AVG(SALARY) > 2500;
-- 43. Yalnız 'Completed' sifarişləri nəzərə alaraq, ümumi miqdarı 10-dan çox olan müştəriləri tap (WHERE + GROUP BY + HAVING).
SELECT CUSTOMER_ID,SUM(QUANTITY) AS SUMQUANTITY 
FROM ORDERS
WHERE STATUS = 'Completed'
GROUP BY CUSTOMER_ID
HAVING SUM(QUANTITY) > 10;
-- 44. Hər il üzrə neçə işçinin işə qəbul olunduğunu göstər (YEAR(HIRE_DATE)).
SELECT YEAR(HIRE_DATE) AS IL,COUNT(EMPLOYEE_ID) AS FIDAN FROM EMPLOYEES
GROUP BY YEAR(HIRE_DATE)
ORDER BY IL;
-- 45. Adı 'A' ilə başlayan və maaşı 2000-dən çox olan işçilər arasında şöbə üzrə orta maaşı tap, yalnız 1-dən çox işçisi olan şöbələri göstər.
SELECT DEPARTMENT_ID,AVG(SALARY) AS SALARYAVG FROM EMPLOYEES
WHERE FIRST_NAME LIKE 'A%' AND SALARY > 2000
GROUP BY DEPARTMENT_ID
HAVING COUNT(*) > 1;
-- 46. 'Stationery' olmayan məhsullar üçün hər kateqoriyanın STOK_CEMI və ORTA_QIYMET dəyərini göstər, ən böyük stoku olan kateqoriya birinci olsun.
SELECT CATEGORY,
       SUM(STOCK_QUANTITY) AS STOK_CEMI,
       AVG(PRICE) AS ORTA_QIYMET FROM PRODUCTS
       WHERE CATEGORY <> 'Stationery'
       GROUP BY CATEGORY
       ORDER BY STOK_CEMI DESC;
-- 47. Endirimi olan sifarişlər üzrə hər status üçün orta endirimi tap.
SELECT STATUS,AVG(DISCOUNT) AS AVGDISCOUNT FROM ORDERS
WHERE DISCOUNT IS NOT NULL
GROUP BY STATUS;

SELECT STATUS,
       COALESCE(AVG(DISCOUNT), 0) AS ORTA_ENDIRIM
FROM ORDERS
GROUP BY STATUS;
-- 48. Email-i NULL olmayan və 'gmail' olmayan müştərilərin şəhərləri üzrə sayını göstər.
SELECT CITY,   
       COUNT(*) AS COUNTEMPLOYEES FROM CUSTOMERS
WHERE EMAIL IS NOT NULL AND EMAIL NOT LIKE '%gmail%'
GROUP BY CITY;