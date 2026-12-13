CREATE DATABASE Practica10BD;
GO

USE Practica10BD;
GO

CREATE TABLE Products_2023 (
    ProductID INT PRIMARY KEY,
    ProductName NVARCHAR(50),
    Price DECIMAL(10, 2)
);

CREATE TABLE Products_2024 (
    ProductID INT PRIMARY KEY,
    ProductName NVARCHAR(50),
    Price DECIMAL(10, 2)
);

INSERT INTO Products_2023 (ProductID, ProductName, Price)
VALUES 
    (1, 'Laptop', 800.00),
    (2, 'Mouse', 20.00),
    (3, 'Keyboard', 30.00),
    (4, 'Monitor', 150.00),
    (5, 'Headset', 25.00);

INSERT INTO Products_2024 (ProductID, ProductName, Price)
VALUES 
    (3, 'Keyboard', 35.00), -- Producto en ambas trablas pero con precio diferente
    (4, 'Monitor', 150.00), -- Producto en ambas tablas, con el mismo precio
    (6, 'Webcam', 40.00),
    (7, 'Microphone', 60.00),
    (8, 'Laptop Stand', 45.00);



------------------------------------------------------
--UNION ELIMINA LAS FILAS DUPLICADAS

SELECT * FROM Products_2023
UNION
SELECT * FROM Products_2024



--UNION ALL COMBINA LOS RESULTADOS DE DOS O MAS CONSULTAS Y NO ELIMINA DUPLICADOS

SELECT * FROM Products_2023
UNION ALL
SELECT * FROM Products_2024




--INTERSECT DEVUELVE SOLO LAS FILAS QUE ESTAN PRESENTES EN AMBAS CONSULTAS

SELECT * FROM Products_2023
INTERSECT
SELECT * FROM Products_2024




--EXCEPT DEVUELVE LAS FILAS DE LA PRIMERA CONSULTA QUE NO ESTAN PRESENTES EN LAS SEGUNDA CONSULTA

SELECT * FROM Products_2023
EXCEPT
SELECT * FROM Products_2024

----
SELECT * FROM Products_2023
WHERE Price > 50
UNION
SELECT * FROM Products_2024
WHERE Price > 50



-----
SELECT ProductName,
	CASE
		WHEN Price > 100 THEN 'Caro'
		ELSE 'Asequible'
	END AS PriceCategory
FROM Products_2023
UNION
SELECT ProductName,
	CASE
		WHEN Price > 100 THEN 'Caro'
		ELSE 'Asequible'
	END AS PriceCategory
FROM Products_2024



