USE AdventureWorks2022;
GO

--Tipos de subconsultas
--Escalares: Devolver un valor.
--De multiples filas.
--Correlacionadas.

--1. Encontrar productos cuyo precio unitario sea mayor al precio
-- promedio de todos los productos.
SELECT Name, ListPrice
FROM Production.Product
WHERE ListPrice > (SELECT AVG(ListPrice) FROM Production.Product);
GO

--2. Encontrar los productos que no se hayan pedido.
SELECT * FROM Sales.SalesOrderDetail;

SELECT Name
FROM Production.Product
WHERE ProductID NOT IN (SELECT ProductID FROM Sales.SalesOrderDetail);

--3. Identificar los productos que han sido comprados por el mayor numero de clientes
-- diferentes en el año 2013.
SELECT P.Name, COUNT(DISTINCT soh.CustomerID) AS NumeroDeCliente
FROM Production.Product p
INNER JOIN Sales.SalesOrderDetail sod ON p.ProductID = sod.ProductID
INNER JOIN Sales.SalesOrderHeader soh ON sod.SalesOrderID = soh.SalesOrderID
WHERE YEAR(soh.OrderDate) = 2013
GROUP BY p.Name
ORDER BY NumeroDeCliente DESC

--Multiples niveles de anidamiento
--nombres de los empleados que son vendedores
SELECT * FROM Person.Person
SELECT * FROM HumanResources.Employee
SELECT * FROM Sales.SalesPerson

SELECT LastName, FirstName
FROM Person.Person
WHERE BusinessEntityID IN
	(SELECT BusinessEntityID FROM HumanResources.Employee
	WHERE BusinessEntityID IN
		(SELECT BusinessEntityID FROM Sales.SalesPerson));