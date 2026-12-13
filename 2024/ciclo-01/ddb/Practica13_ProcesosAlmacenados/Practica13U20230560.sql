/*Practica 13  procesos almacenados usando IF, ELSE IF, ELSE Y DECLARANDO VARIABLE */

USE AdventureWorks2022


/*proceso almanacenado que calcule el descuento de un pedido*/
CREATE OR ALTER PROCEDURE SpCalcularDescuentoPedido
@OrderID INT,
@Descuento DECIMAL(5,2) OUTPUT 

AS
BEGIN
	DECLARE @OrdenTotal MONEY
	SELECT @OrdenTotal = SUM(LineTotal)
	FROM Sales.SalesOrderDetail
	WHERE SalesOrderID = @OrderID

	IF @OrdenTotal > 10000
		SET @Descuento = 0.1

	ELSE IF @OrdenTotal > 5000
		SET @Descuento = 0.075

	ELSE 
		SET @Descuento = 0.05

SELECT LineTotal, SalesOrderID, UnitPrice, @Descuento as Descuento
FROM Sales.SalesOrderDetail
END

EXEC SpCalcularDescuentoPedido 43659 , 1





/*Calcule el costo de envio de un producto*/
CREATE OR ALTER PROCEDURE  SpCalShippingProduct
	@IdOrden INT,
	@CostoEnvio MONEY OUTPUT 

AS
BEGIN
	DECLARE @ordenTotal MONEY
	DECLARE @MetodoEnvio NVARCHAR(50)

SELECT @ordenTotal = SUM(SOD.LineTotal),
		@MetodoEnvio = PSM.Name
		

FROM Sales.SalesOrderDetail SOD
INNER JOIN Sales.SalesOrderHeader SOH ON SOD.SalesOrderID = SOH.SalesOrderID
INNER JOIN Purchasing.ShipMethod PSM ON SOH.ShipMethodID = PSM.ShipMethodID
WHERE SOH.SalesOrderID = @IdOrden
GROUP BY PSM.Name

IF @MetodoEnvio = 'ZY - EXPRESS'

	SET @CostoEnvio = @ordenTotal * 0.05

ELSE IF @MetodoEnvio = 'CARGO TRANSPORT 5'
	SET @MetodoEnvio = @ordenTotal + 0.2

ELSE 
	SET @CostoEnvio = @ordenTotal + 0.5

SELECT @MetodoEnvio, @CostoEnvio, SOD.LineTotal, SOD.UnitPrice, PSM.Name
FROM Sales.SalesOrderDetail SOD 
INNER JOIN Sales.SalesOrderHeader SOH ON SOD.SalesOrderID = SOH.SalesOrderID
INNER JOIN Purchasing.ShipMethod PSM ON SOH.ShipMethodID = PSM.ShipMethodID

END

EXEC SpCalShippingProduct 43659, 20

SELECT * FROM Sales.SalesOrderDetail
SELECT * FROM Sales.SalesOrderHeader