-- Crear la base de datos
CREATE DATABASE EjemploBDPractica2;
GO

-- Seleccionar la base de datos recién creada
USE EjemploBDPractica2;
GO

-- Crear la tabla "Clientes"
CREATE TABLE Clientes (
    ClienteID INT PRIMARY KEY,
    Nombre VARCHAR(50),
    Apellido VARCHAR(50),
    Email VARCHAR(100)
);
GO

-- Crear la tabla "Pedidos"
CREATE TABLE Pedidos (
    PedidoID INT PRIMARY KEY,
    ClienteID INT FOREIGN KEY REFERENCES Clientes(ClienteID),
    FechaPedido DATE,
    Total DECIMAL(10, 2)
);
GO

--INSERT INTO CLIENTES
INSERT INTO Clientes (ClienteID, Nombre, Apellido, Email)
VALUES (1, 'Juan', 'Perez', 'juan@example.com');

INSERT INTO Clientes (ClienteID, Nombre, Apellido, Email)
VALUES (2, 'Maria', 'Lopez', 'maria@example.com');


--INSERT INTO PEDIDOS
INSERT INTO Pedidos (PedidoID, ClienteID, FechaPedido, Total)
VALUES (1, 1, '2024-02-20', 150.50);

INSERT INTO Pedidos (PedidoID, ClienteID, FechaPedido, Total)
VALUES (2, 2, '2024-02-21', 200.25);

-- Obtener todos los clientes y sus pedidos
SELECT * FROM Clientes;
SELECT * FROM Pedidos;


-- Modificar el nombre de un cliente
UPDATE Clientes SET Nombre = 'Pedro' WHERE ClienteID = 1;


-- Eliminar un pedido
DELETE FROM Pedidos WHERE PedidoID = 2;

-- Agregar una nueva columna a la tabla Clientes
ALTER TABLE Clientes
ADD Telefono VARCHAR(20);





