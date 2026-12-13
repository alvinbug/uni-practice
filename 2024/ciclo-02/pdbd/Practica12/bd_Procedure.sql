CREATE DATABASE GestionVentas;
GO

USE GestionVentas;
GO

CREATE TABLE Productos (
    ProductoID INT PRIMARY KEY IDENTITY(1, 1),
    Nombre NVARCHAR(100),
    Precio DECIMAL(10, 2),
    Stock INT
);

INSERT INTO Productos (Nombre, Precio, Stock) VALUES ('Laptop', 1500.00, 10);
INSERT INTO Productos (Nombre, Precio, Stock) VALUES ('Smartphone', 800.00, 20);
INSERT INTO Productos (Nombre, Precio, Stock) VALUES ('Tablet', 500.00, 15);
INSERT INTO Productos (Nombre, Precio, Stock) VALUES ('Monitor', 300.00, 25);
INSERT INTO Productos (Nombre, Precio, Stock) VALUES ('Teclado', 50.00, 100);
INSERT INTO Productos (Nombre, Precio, Stock) VALUES ('Mouse', 25.00, 150);

CREATE TABLE Ventas (
    VentaID INT PRIMARY KEY IDENTITY(1, 1),
    FechaVenta DATETIME DEFAULT GETDATE(),
    Total DECIMAL(10, 2)
);

CREATE TABLE DetallesVentas (
    DetalleID INT PRIMARY KEY IDENTITY(1, 1),
    VentaID INT FOREIGN KEY REFERENCES Ventas(VentaID),
    ProductoID INT FOREIGN KEY REFERENCES Productos(ProductoID),
    Cantidad INT,
    PrecioUnitario DECIMAL(10, 2),
    Subtotal DECIMAL(10, 2)
);

CREATE TABLE Inventario (
    MovimientoID INT PRIMARY KEY IDENTITY(1, 1),
    ProductoID INT FOREIGN KEY REFERENCES Productos(ProductoID),
    FechaMovimiento DATETIME DEFAULT GETDATE(),
    TipoMovimiento NVARCHAR(50),
    Cantidad INT
);

---////____////----////
CREATE TYPE DetalleVentaType AS TABLE(
	ProductoID INT,
	Cantidad INT
);
GO

CREATE OR ALTER PROCEDURE GenerarVentasConDetalles
	@Detalles DetalleVentaType READONLY
AS
BEGIN
	DECLARE @VentaID INT;
	DECLARE @Total DECIMAL(10, 2);

	BEGIN TRANSACTION;

	--CREAR LA VENTA SIN CALCULAR EL TOTAL
	INSERT INTO Ventas(Total)VALUES(0);
	SET @VentaID = SCOPE_IDENTITY();

	--INSERTAR LOS DETALLES DE LA VENTA Y DESCONTAR EL STOCK
	INSERT INTO DetallesVentas(VentaID, ProductoID, Cantidad, PrecioUnitario, Subtotal)
	SELECT
		@VentaID,
		d.ProductoID,
		d.Cantidad,
		P.Precio,
		d.Cantidad * p.Precio AS Subtotal
	FROM @Detalles d
	JOIN Productos p ON d.ProductoID = p.ProductoID;


	--CALCULAR EL TOTAL A LA VENTA SUMANDO LOS SUBTOTALES
	SELECT @Total = SUM(d.Cantidad * p.Precio)
	FROM @Detalles d
	JOIN Productos p ON d.ProductoID = p.ProductoID;

	--ACTUALIZAR EL TOTAL DE LA VENTA EN LA TABLA VENTAS
	UPDATE Ventas
	SET Total = @Total
	WHERE VentaID = @VentaID;

	--ACTUALIZAR EL STOCK DE LOS PRODUCTOS
	UPDATE p
	SET p.Stock = p.Stock - d.Cantidad
	FROM Productos p
	JOIN @Detalles d ON p.ProductoID = d.ProductoID

	--REGISTRAR SALIDA EN EL INVENTARIO
	INSERT INTO Inventario(ProductoID, TipoMovimiento, Cantidad)
	SELECT ProductoID, 'Salida', Cantidad FROM @Detalles

	COMMIT TRANSACTION;
END;

SELECT * FROM Productos
SELECT * FROM Ventas
SELECT * FROM DetallesVentas
SELECT * FROM Inventario
GO

DECLARE @Detalles DetalleVentaType;

INSERT INTO @Detalles(ProductoID, Cantidad) VALUES(1, 2) --LAPTOP X2
INSERT INTO @Detalles(ProductoID, Cantidad) VALUES(2, 3) --SMARTPHONE X3
INSERT INTO @Detalles(ProductoID, Cantidad) VALUES(5, 5) --TECLADO X5

EXEC GenerarVentasConDetalles @Detalles;

