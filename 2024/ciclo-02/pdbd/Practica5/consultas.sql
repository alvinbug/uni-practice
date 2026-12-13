USE AdventureWorks2022;

SELECT * FROM Production.Product;

SELECT 
	ProductID,
	ListPrice, 
	CASE 
		WHEN ListPrice < 500 THEN 'Barato'
		WHEN ListPrice BETWEEN 500 AND 1000 THEN 'Medio'
	ELSE 'Caro'
	END AS CategoriaPrecio
FROM Production.Product;



/*CREAR UN PROCEDIMIENTO ALMACENADO QUE CALCULE UN DESCUENTO SOBRE EL TOTAL
DE UNA ORDEN EN FUNCION DE LA CANTIDAD DE PRODUCTOS COMPRADO, SI SE HAN COMPRADO
MAS DE 10 PRODUCTOS, SE APLICARA UN DESCUENTO DEL 15%, SI HAN COMPRADO ENTRE 5 A 10 PRODUCTOS,
SE APLICARA UN DESCUENTO DEL 10%, PARA CUALQUIER OTRA CANTIDAD, NO SE APLICARA DESCUENTO...*/


SELECT * FROM Sales.SalesOrderDetail;
GO

CREATE OR ALTER PROCEDURE Descuento
    @OrdenID INT
AS
BEGIN
    DECLARE @TotalProductos INT, @Descuento DECIMAL(18, 2), @TotalConDescuento DECIMAL(18, 2);

    SELECT @TotalProductos = COUNT(*)
    FROM Sales.SalesOrderDetail
    WHERE SalesOrderID = @OrdenID;

    IF @TotalProductos > 10
        SET @Descuento = 0.15;
    ELSE IF @TotalProductos BETWEEN 5 AND 10
        SET @Descuento = 0.1;
	ELSE 
		SET @Descuento = 0;

	SELECT @TotalConDescuento = SUM(LineTotal) * (1 - @Descuento)
	FROM Sales.SalesOrderDetail
	WHERE SalesOrderID = @OrdenID;

	PRINT 'El total con descuento para la orden ' + CAST(@OrdenID AS VARCHAR) + ' es: $' + CAST(@TotalConDescuento AS VARCHAR)
END;
GO

EXEC Descuento 43659;

SELECT SUM(LineTotal) FROM Sales.SalesOrderDetail WHERE SalesOrderID = 43659;



