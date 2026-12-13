/*
practica #11 crear un proceso almacenado que espere 2 parametros el cual el primero deba filtrar
por nombre producto debe ser igual crown race el segundo parametro debe filtrar por nivel de stock y el ultimo parametro la fecha debe ser 
mayor a la siguiente 2014-02-08 10:01:36.827
*/

CREATE OR ALTER PROCEDURE SpFiltroPorNivelStockProductoFecha
@Nombre NVARCHAR(50),
@NivelStock INT,
@fecha DATETIME,
@CostoStandar FLOAT
AS
BEGIN 
	SELECT ProductID, NAME, ProductNumber, SafetyStockLevel, StandardCost, ModifiedDate
	from Production.Product
	WHERE NAME = @Nombre and SafetyStockLevel > @NivelStock and ModifiedDate > @fecha and StandardCost >= @CostoStandar
END

EXEC SpFiltroPorNivelStockProductoFecha 'Bearing Ball', 900, '2014-02-8 10:01:36.7', 0

SELECT * FROM Production.Product


/*
PROCESO ALMACENADO NUMERO 2 PRACTICA 11
este proceso almacenado debe filtrar por tipo de tarjeta de credito por mes de vencimiento y por año de 
vencimiento las tarjetas de los usuarios mostrar la siguiente informacion, Id tipo de tarjeta, tipo de tarjeta
, y fecha de vencimiento
*/

CREATE OR ALTER PROCEDURE SpFiltrarPorTipoDeTargetaPorFechaMes
/*ACA SE DEFINEN LOS PARAMETOS*/
@TipoTarjetaCredito NVARCHAR(50),
@MesVencimiento INT, 
@AñoVencimiento INT 
AS
BEGIN
/*Acá va la consulta y la logica de proceso*/
SELECT CreditCardID, CardType, ExpMonth, ExpYear
	FROM Sales.CreditCard
	WHERE Cardtype = @TipoTarjetaCredito AND ExpMonth >= @MesVencimiento AND ExpYear >= @AñoVencimiento
END

EXEC SpFiltrarPorTipoDeTargetaPorFechaMes 'SuperiorCard', 6, 2006

SELECT * FROM Sales.CreditCard
