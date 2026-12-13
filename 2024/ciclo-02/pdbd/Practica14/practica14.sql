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


CREATE OR ALTER TRIGGER pruebaAfter
ON Ventas
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
	SELECT * FROM Productos;
END;
GO

INSERT INTO Ventas(Total) VALUES(0)
SELECT * FROM Ventas
GO

--INSTEAD OF
CREATE OR ALTER TRIGGER pruebaInsteadOf
ON Ventas
INSTEAD OF INSERT, UPDATE, DELETE
AS
BEGIN
	SELECT * FROM Productos
	SELECT * FROM inserted
	SELECT * FROM deleted
END;
GO

INSERT INTO Ventas(Total) VALUES(8)
DELETE FROM Ventas WHERE VentaID = 1;
SELECT * FROM Ventas


SELECT * FROM sys.triggers

SELECT OBJECT_DEFINITION(OBJECT_ID('pruebaAfter'));

DROP TRIGGER pruebaAfter;
go

CREATE OR ALTER TRIGGER Tgr_ForCreateTable
ON DATABASE
FOR CREATE_TABLE --ALTER_TABLE, DROP_TABLE, CREATE_VIEW...
AS
BEGIN
	PRINT 'Se ha creado una nueva tabla en la base de datos'
END;
GO

create table hola2(id int)
GO

CREATE OR ALTER TRIGGER Tgr_AfterCreateTable
ON DATABASE
AFTER CREATE_TABLE --ALTER_TABLE, DROP_TABLE, CREATE_VIEW...
AS
BEGIN
	PRINT 'Se ha creado una nueva tabla en la base de datos'
END;
GO

