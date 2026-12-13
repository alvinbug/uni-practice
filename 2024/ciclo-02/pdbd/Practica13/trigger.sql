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
GO

--Crear Tigger
CREATE OR ALTER TRIGGER ProcesarVenta
ON DetallesVentas
AFTER INSERT
AS
BEGIN
	DECLARE @NuevaVentaID INT;
	DECLARE @Total DECIMAL(18,2);

	--Insertar una nueva venta
	INSERT INTO Ventas (Total) VALUES(0);
	SET @NuevaVentaID = SCOPE_IDENTITY();

	--Actualizar los detalles para asociarlos a la nueva venta
	UPDATE DetallesVentas
	SET VentaID = @NuevaVentaID
	WHERE DetalleID IN (SELECT DetalleID FROM inserted);

	--Calcular el total de la nueva venta
	SELECT @Total = SUM(Subtotal)
	FROM DetallesVentas
	WHERE VentaID = @NuevaVentaID;

	--Actualizar el total de la venta
	UPDATE Ventas
	SET Total = @Total
	WHERE VentaID = @NuevaVentaID;

	--Actualizar el stock en productos
	UPDATE p
	SET p.Stock = p.Stock - i.Cantidad
	FROM Productos p
	JOIN inserted i ON p.ProductoID = i.ProductoID;

	--Registrar las salidas en el inventario
	INSERT INTO Inventario(ProductoID, TipoMovimiento, Cantidad)
	SELECT ProductoID, 'Salida', Cantidad
	FROM inserted;
END;
GO

--USO
INSERT INTO DetallesVentas(ProductoID, Cantidad, PrecioUnitario, Subtotal)
SELECT
	Detalles.ProductoID,
	Cantidad,
	Precio,
	Cantidad * Precio
FROM (
	VALUES
		(1, 2), --Laptop x2
		(2, 3) --Smartphone x3
) AS Detalles(ProductoID, Cantidad)
JOIN Productos ON Detalles.ProductoID = Productos.ProductoID;


SELECT * FROM Inventario
SELECT * FROM Productos
SELECT * FROM Ventas
SELECT * FROM DetallesVentas