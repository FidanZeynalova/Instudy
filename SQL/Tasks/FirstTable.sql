CREATE DATABASE MyFirstDB --DataBase yaratdım
USE MyFirstDB --DataBase keçid etdim və üzərində işləyirəm.

--İlk Table yaradıram.
CREATE TABLE Customers(
	CustomerİD INT PRIMARY KEY IDENTITY, --IDENTITY(1,1)= İD biz daxil etməsəkdə hər dəfə 1-1 artıq. Mörtərizə olmasa bunu default kimi qəbul edir və bir bir artırır yox əgər istəsək ki 2 yaxud 5-5 artırılsın onda (1,2) kimi yazılır.
	FirstName NVARCHAR(50) NOT NULL,
	LastName NVARCHAR(50) NOT NULL,
	Age INT NOT NULL CHECK(Age>18),
	Phone VARCHAR(14) UNIQUE,
	RegistrationDate DATE DEFAULT GETDATE() 
)

SELECT * FROM Customers --Mənə nə yazmışamsa onu göstərir.


CREATE TABLE Stores(
	StoreİD INT PRIMARY KEY IDENTITY,
	StoreName NVARCHAR(30) NOT NULL,
	Category NVARCHAR(30) NOT NULL,
	OpeningDate DATE 
)

SELECT * FROM Stores


CREATE TABLE Products(
	ProductİD INT PRIMARY KEY IDENTITY,
	ProductName NVARCHAR(30) NOT NULL,
	Category NVARCHAR(30) NOT NULL
)

SELECT * FROM Products

CREATE TABLE Orders(
	OrderİD INT PRIMARY KEY IDENTITY,
	CustomerİD INT,
	ProductİD INT,
	StoreİD INT,
	Quantity INT,
	UnitPrice DECIMAL(10,2)

	CONSTRAINT Orders_CustomerİD FOREIGN KEY (CustomerİD) REFERENCES Customers(CustomerİD), --CONSTRAINT key adını veririk ki həm qarışıqlıq olmasın həmdə kod səliqə baxımından.
	CONSTRAINT Orders_ProductİD FOREIGN KEY (ProductİD) REFERENCES Products(ProductİD),
	CONSTRAINT Orders_StoreİD FOREIGN KEY (StoreİD) REFERENCES Stores(StoreİD)

)

SELECT * FROM Orders
DROP TABLE Orders