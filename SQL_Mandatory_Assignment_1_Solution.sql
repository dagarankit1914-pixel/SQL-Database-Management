CREATE DATABASE SQLAssignment1;
GO
USE SQLAssignment1;
GO

CREATE TABLE Salesman(
 SalesmanId INT PRIMARY KEY,
 Name VARCHAR(50),
 Commission DECIMAL(10,2),
 City VARCHAR(50) CONSTRAINT DF_City DEFAULT 'Unknown',
 Age INT
);

CREATE TABLE Customer(
 SalesmanId INT,
 CustomerId INT,
 CustomerName VARCHAR(50) NOT NULL,
 PurchaseAmount INT
);

CREATE TABLE Orders(
 OrderId INT,
 CustomerId INT,
 SalesmanId INT,
 OrderDate DATE,
 Amount MONEY
);

INSERT INTO Salesman VALUES
(101,'Joe',50,'California',17),
(102,'Simon',75,'Texas',25),
(103,'Jessie',105,'Florida',35),
(104,'Danny',100,'Texas',22),
(105,'Lia',65,'New Jersey',30),
(107,'David',80,'Chicago',28),
(110,'John',90,'Boston',31);

INSERT INTO Customer VALUES
(101,2345,'Andrew',550),
(103,1575,'Lucky',4500),
(104,2346,'Andrew',4000),
(107,3747,'Remona',2700),
(110,4004,'Julia',4545);

ALTER TABLE Customer
ADD CONSTRAINT FK_Customer_Salesman
FOREIGN KEY (SalesmanId) REFERENCES Salesman(SalesmanId);

INSERT INTO Orders VALUES
(5001,2345,101,'2021-07-01',550),
(5003,1234,105,'2022-02-15',1500);

-- Task 1
INSERT INTO Orders VALUES
(5004,1575,103,'2022-08-20',1200);

-- Task 3
SELECT *
FROM Customer
WHERE CustomerName LIKE '%N'
AND PurchaseAmount>500;

-- Task 4
SELECT SalesmanId FROM Salesman
UNION
SELECT SalesmanId FROM Customer;

SELECT SalesmanId FROM Salesman
UNION ALL
SELECT SalesmanId FROM Customer;

-- Task 5
SELECT
O.OrderDate,
S.Name AS SalesmanName,
C.CustomerName,
S.Commission,
S.City
FROM Orders O
INNER JOIN Salesman S
ON O.SalesmanId=S.SalesmanId
INNER JOIN Customer C
ON C.SalesmanId=S.SalesmanId
WHERE C.PurchaseAmount BETWEEN 500 AND 1500;

-- Task 6
SELECT *
FROM Salesman S
RIGHT JOIN Orders O
ON S.SalesmanId=O.SalesmanId;
