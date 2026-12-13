USE AdventureWorks2022

SELECT * FROM Production.Product;

--Obtener la lista de prictuso y sus subcategorias
SELECT p.NAME AS Product, ps.NAME AS Subcategory FROM Production.Product p
INNER JOIN Production.ProductCategory ps ON p.ProductSubcategoryID = ps.ProductCategoryID;

--Obtener la lista de productos y sus subcategorias, incluyendo productos sin subcategoria
SELECT p.NAME AS Product, ps.NAME AS Subcategory FROM Production.Product p
LEFT JOIN Production.ProductCategory ps ON p.ProductSubcategoryID = ps.ProductCategoryID;

SELECT * FROM Production.ProductCategory
--Obtener la lista de subcategoria y los productos correspondientes, incluyendo subcategorias sin productos
SELECT p.NAME AS Product, ps.NAME AS Subcategory FROM Production.ProductSubcategory ps
RIGHT JOIN Production.Product p ON ps.ProductSubcategoryID = p.ProductSubcategoryID;

--obtener la lista completa de productos y subcategorias, incluyendo productos sin subcategoria y subcategoria sin productos
SELECT p.NAME AS Product, ps.NAME AS Subcategory FROM Production.Product p
FULL JOIN Production.ProductSubcategory ps ON ps.ProductSubcategoryID = ps.ProductSubcategoryID;

--obtener todas las combinaciones posibles de productos y subcategorias 
SELECT p.NAME AS Product, ps.NAME AS Subcategory FROM Production.Product p
CROSS JOIN Production.ProductSubcategory ps 

SELECT * FROM HumanResources.Employee;


--obtener una lista de empleados y sus respectivos jefes
SELECT COUNT (OrganizationLevel) FROM HumanResources.Employee
GROUP BY OrganizationLevel

SELECT e1.BusinessEntityID AS EmpleadoID, e1.JobTitle AS Titulo, e2.BusinessEntityID AS Manager, e2.JobTitle AS Titulo FROM HumanResources.Employee e1
INNER JOIN HumanResources.Employee e2 ON e1.OrganizationLevel = e2.OrganizationLevel - 1
WHERE e1.BusinessEntityID != e2.BusinessEntityID;



---TAREA AQUI
-- Obtener todas las combinaciones posibles de productos y subcategorías
SELECT p.Name AS Producto, ps.Name AS Subcategoría
FROM Production.Product p
CROSS JOIN Production.ProductSubcategory ps;


SELECT * FROM Production.Product;
SELECT * FROM Production.ProductSubcategory;


SELECT COUNT(*)
FROM Production.Product p
CROSS JOIN Production.ProductSubcategory ps;
