CREATE DATABASE MiBaseDeDatos;
GO

USE MiBaseDeDatos;
GO

-- Tabla Cliente
CREATE TABLE Cliente (
    id_cliente INT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(100) NOT NULL,
    correo NVARCHAR(100) NOT NULL UNIQUE
);

-- Tabla Pedido (relacionada con Cliente)
CREATE TABLE Pedido (
    id_pedido INT IDENTITY(1,1) PRIMARY KEY,
    id_cliente INT,
    fecha_pedido DATE NOT NULL,
    monto DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);
GO

INSERT INTO Cliente (nombre, correo) VALUES ('Carlos Gómez', 'carlos.gomez@example.com');
GO

--STORED PARA INSERTAR UN CLIENTE 

CREATE PROCEDURE sp_InsertarCliente
    @nombre NVARCHAR(100),
    @correo NVARCHAR(100)
AS
BEGIN
    INSERT INTO Cliente (nombre, correo)
    VALUES (@nombre, @correo);
END;
GO




--STORED PARA ACTUALIZAR UN CLIENTE 
CREATE PROCEDURE sp_ActualizarCliente
    @id_cliente INT,
    @nombre NVARCHAR(100),
    @correo NVARCHAR(100)
AS
BEGIN
    UPDATE Cliente
    SET nombre = @nombre, correo = @correo
    WHERE id_cliente = @id_cliente;
END;
GO



--STORED PARA VISUALIZAR UN CLIENTE
CREATE PROCEDURE sp_VerClientes
AS
BEGIN
    SELECT * FROM Cliente;
END;
GO



--STORED PARA ELIMINAR UN CLIENTE
CREATE PROCEDURE sp_EliminarCliente
    @id_cliente INT
AS
BEGIN
    DELETE FROM Cliente
    WHERE id_cliente = @id_cliente;
END;
GO

SELECT * FROM Cliente

EXEC sp_InsertarCliente 'Ana Pérez', 'ana.perez@example.com';
EXEC sp_ActualizarCliente 1, 'Carlos Gómez Actualizado', 'carlos.actualizado@example.com';
EXEC sp_VerClientes;
EXEC sp_EliminarCliente 1;
