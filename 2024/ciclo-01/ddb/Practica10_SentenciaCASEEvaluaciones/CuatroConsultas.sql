USE AdventureWorks2022

/*
Primer consulta Practica #10
usando case, if y else crear una consulta para clasificar productos por alto costo
*/

SELECT ProductID, Name, ListPrice, 
	CASE
		WHEN ListPrice > 800 THEN 'El producto es caro'
		ELSE 'El producto es bajo'
	END AS Categoria

FROM Production.Product



/*
Segunda consulta Practica #10
crear un caso usando clausula CASE entonces crear una consulta que califique al tipo de persona
segun lo que haya en la tabla person
*/

SELECT BusinessEntityID, FirstName, LastName,
		CASE
			WHEN PersonType = 'EM' THEN 'Empleado'
			WHEN PersonType = 'IN' THEN 'Administrador'
			WHEN PersonType = 'SC' THEN 'Comprador'

		END AS tipoDepersona
FROM Person.Person




/*
Tercera consulta Practica #10
usando case crear una consulta para clasificar las ordenes por orden de alto valor como condicion 800
*/

SELECT SalesOrderID, OrderDate, TotalDue, 
	CASE
		WHEN TotalDue > 800 THEN 'Orden de alto valor prioridad'
		ELSE 'Orden de bajo valor'
	END AS tipoDeOrden
FROM Sales.SalesOrderHeader

SELECT * FROM Sales.SalesOrderHeader


/*
Cuarta consulta Practica #10
usando Case, max, min, crear una consulta que clasifique por maximo precio de producto y por minimo precio de producto
*/

SELECT ProductID, NAME, SafetyStockLevel,
	MAX(ListPrice) AS 'Precio Maximo',
	MIN(listPrice) AS 'Precio Minimo',
	CASE
		WHEN MAX(ListPrice) > 1000 THEN 'El producto tiene precio alto' 
		ELSE 'Producto de bajo precio'
	END AS PrecioProducto
FROM Production.Product
GROUP BY ProductID, NAME, SafetyStockLevel

SELECT * FROM Production.Product
