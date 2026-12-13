CREATE DATABASE practica15;
GO

USE practica15;
GO

CREATE TABLE productos (
    id INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255),
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    fecha_creacion DATETIME DEFAULT GETDATE(),
    is_date BIT DEFAULT 0
);
GO

INSERT INTO productos (nombre, descripcion, precio, stock)
VALUES ('producto nuevo', 'describirlo', 10.00, 500);
GO

CREATE TABLE auditoria_productos (
    usuario VARCHAR(100),
    operacion VARCHAR(50),
    fecha_operacion DATETIME
);
GO

CREATE OR ALTER PROCEDURE sp_descuento_stock
@producto_id INT,
@descuento INT
AS
BEGIN
    DECLARE @stock_actual INT;

    -- Obtener el stock actual del producto
    SELECT @stock_actual = stock FROM productos WHERE id = @producto_id;

    -- Verificar si hay suficiente stock para descontar
    IF @stock_actual < @descuento
    BEGIN
        RAISERROR('No hay suficiente stock para aplicar el descuento', 16, 1);
        RETURN;
    END

    -- Actualizar el stock del producto
    UPDATE productos
    SET stock = stock - @descuento, is_date = 1
    WHERE id = @producto_id;

    -- Registrar la operación en la auditoría
    INSERT INTO auditoria_productos (usuario, operacion, fecha_operacion)
    VALUES (SYSTEM_USER, 'descuento', GETDATE());

    -- Resetear is_date
    UPDATE productos
    SET is_date = 0
    WHERE id = @producto_id;
END;
GO

DECLARE @producto_id INT;
SET @producto_id = (SELECT TOP 1 id FROM productos ORDER BY fecha_creacion DESC);
EXEC sp_descuento_stock @producto_id, 80;
GO

-- Verificar el stock del producto después del descuento

DECLARE @producto_id INT;
SELECT * FROM productos WHERE id = @producto_id;

-- Verificar las entradas en la auditoría
SELECT * FROM auditoria_productos;
GO

CREATE OR ALTER TRIGGER trg_limitar_inserciones
ON productos
AFTER INSERT
AS
BEGIN
    IF EXISTS (SELECT 1 FROM inserted WHERE is_date = 0)
    BEGIN
        DECLARE @usuario VARCHAR(100) = SYSTEM_USER;
        DECLARE @fecha_actual DATETIME = GETDATE();
        DECLARE @fecha_inicio DATETIME = CONVERT(DATETIME, CONVERT(DATE, @fecha_actual));
        DECLARE @fecha_fin DATETIME = DATEADD(DAY, 1, @fecha_inicio);

        IF (SELECT COUNT(*) FROM auditoria_productos
            WHERE usuario = @usuario
            AND operacion = 'insert'
            AND fecha_operacion BETWEEN @fecha_inicio AND @fecha_fin) >= 5
        BEGIN
            RAISERROR('Límite de 5 inserciones de productos por día alcanzado!!', 16, 1);
            ROLLBACK TRANSACTION;
        END
        ELSE
        BEGIN
            INSERT INTO auditoria_productos (usuario, operacion, fecha_operacion)
            VALUES (@usuario, 'insert', GETDATE());
        END
    END
END;
GO

CREATE OR ALTER TRIGGER trg_limitar_update
ON productos
AFTER UPDATE
AS
BEGIN
    IF EXISTS (SELECT 1 FROM inserted WHERE is_date = 0)
    BEGIN
        DECLARE @usuario VARCHAR(100) = SYSTEM_USER;
        DECLARE @fecha_actual DATETIME = GETDATE();
        DECLARE @fecha_inicio DATETIME = CONVERT(DATETIME, CONVERT(DATE, @fecha_actual));
        DECLARE @fecha_fin DATETIME = DATEADD(DAY, 1, @fecha_inicio);

        IF (SELECT COUNT(*) FROM auditoria_productos
            WHERE usuario = @usuario
            AND operacion = 'update'
            AND fecha_operacion BETWEEN @fecha_inicio AND @fecha_fin) >= 3
        BEGIN
            RAISERROR('Límite de 3 actualizaciones de productos por día alcanzado!!', 16, 1);
            ROLLBACK TRANSACTION;
        END
        ELSE
        BEGIN
            INSERT INTO auditoria_productos (usuario, operacion, fecha_operacion)
            VALUES (@usuario, 'update', GETDATE());
        END
    END
END;
GO

SELECT * FROM productos