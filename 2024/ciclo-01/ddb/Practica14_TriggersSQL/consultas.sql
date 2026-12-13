CREATE DATABASE PedidosExpress

USE PedidosExpress

----clientes
CREATE TABLE Clientes(
	id_cliente int identity (1,1) primary key,
	nombre nvarchar(50),
	direccion nvarchar(100),
	telefono nvarchar(50)
)

CREATE OR ALTER PROCEDURE SpInsertarCliente
	@nombre nvarchar(50),
	@direccion nvarchar(100),
	@telefono nvarchar(50)
AS
BEGIN 
	INSERT INTO Clientes (nombre, direccion, telefono) VALUES (@nombre, @direccion, @telefono)
END
SELECT * FROM Clientes
EXEC SpInsertarCliente 'Alvin Rosales', 'El Salvador', '78787878'


----remitentes
CREATE TABLE Remitentes (
	id_remitente int identity(1,1) primary key,
	nombre nvarchar(50),
	direccion nvarchar(100),
	telefono nvarchar(50)
);



CREATE OR ALTER PROCEDURE SpInsertarRemitente
	@nombre nvarchar(50),
	@direccion nvarchar(100),
	@telefono nvarchar(50)
AS	
BEGIN 
	INSERT INTO Remitentes(nombre, direccion, telefono) VALUES (@nombre, @direccion, @telefono)

	SELECT * FROM Remitentes

END

EXEC SpInsertarRemitente 'Rosales', 'Canada', '77777777'


--envios
CREATE TABLE Envios(
	id_envio int identity(1,1) primary key , 
	id_cliente int foreign key REFERENCES Clientes(id_cliente),
	id_remitente int foreign key REFERENCES Remitentes(id_remitente),
	codigo nvarchar(10),
	peso DECIMAL(5,2),
	valor DECIMAL (10,2),
	fecha DATETIME 
)

CREATE OR ALTER PROCEDURE SpInsertarEnvio
	@id_cliente int,
	@id_remitente int,
	@codigo nvarchar(10),
	@peso DECIMAL(5,2),
	@valor DECIMAL (10,2)


AS 
BEGIN 
	INSERT INTO Envios(id_cliente, id_remitente, codigo, peso, valor, fecha) VALUES
	(@id_cliente, @id_remitente, @codigo, @peso, @valor, GETDATE())

	SELECT c.nombre, r.nombre, e.codigo, e.peso, e.valor, e.fecha
	FROM Envios e
	INNER JOIN Clientes c on e.id_cliente = c.id_cliente
	INNER JOIN Remitentes r on e.id_remitente = r.id_remitente
END

EXEC SpInsertarEnvio 1, 1, '123AM', 5.2, 10.2

--paquetes
CREATE TABLE Paquetes(
	id_paquete int identity(1,1) primary key,
	id_envios int foreign key REFERENCES Envios(id_envio),
	descripcion nvarchar(100),
	valor DECIMAL(10,2)
)

CREATE PROCEDURE SpInsertarPaquetes
	@id_envios int ,
	@descripcion nvarchar(100),
	@valor DECIMAL(10,2)
AS
BEGIN 
	INSERT INTO Paquetes(id_envios, descripcion, valor) VALUES (@id_envios, @descripcion, @valor)
	SELECT e.codigo, e.peso, e.valor, e.fecha, p.descripcion
	FROM Paquetes p
	INNER JOIN Envios e on p.id_envios = e.id_envio
END

EXEC SpInsertarPaquetes 1, 'envio #1', 10.5

---logNotifications
CREATE TABLE logNotifications(
	id_log INT IDENTITY(1,1) PRIMARY KEY,
	mensaje nvarchar(255),
	fecha datetime
)

EXEC SpInsertarEnvio 1, 1, '123AW', 5.2, 10,2

SELECT * FROM Envios
INSERT INTO Envios (id_cliente, id_remitente, codigo, peso, valor, fecha) VALUES (1,1, '123AW', 5.2, 10.2, GETDATE())

---treliminar envios por dia
CREATE OR ALTER TRIGGER TrLimitarEnviosPorDia
on Envios
FOR INSERT
AS
BEGIN
	DECLARE @id_cliente INT;

	SELECT @id_cliente = id_cliente

	FROM inserted

	DECLARE @enviosHoy INT;

	SELECT @enviosHoy = COUNT(*)

	FROM Envios

	WHERE id_cliente = @id_cliente AND CAST (fecha AS DATE) = CAST(GETDATE() AS DATE);

	IF @enviosHoy >=3

	BEGIN
		ROLLBACK TRANSACTION;
		RAISERROR ('Limite de envios alcanzados', 16, 1);
		RETURN;
	END
END;



----lognotificaciones
CREATE TABLE logNotificaciones(
	id_log INT IDENTITY(1,1) PRIMARY KEY,
	mensaje nvarchar(255),
	fecha datetime
)


CREATE OR ALTER TRIGGER TrNotificationsNewCliente
ON Clientes
AFTER INSERT
AS 
BEGIN 
	DECLARE @nombre nvarchar(50);
	DECLARE @direccion nvarchar(100);
	DECLARE @telefono nvarchar(50);

	SELECT @nombre = nombre, @direccion = direccion, @telefono= telefono
	FROM inserted

	INSERT INTO LogNotificaciones (mensaje, fecha)
	VALUES (CONCAT('SE HA INSERTADO EL NUEVO CLIENTE: ', @nombre, 'Con direccion', @direccion, 'con numero de telefono', @telefono), GETDATE());
	
	PRINT CONCAT('Se ha insertado el nuevo cliente: ', @nombre, 'Con direccion', @direccion, 'con numero de telefono', @telefono);
END;

EXEC SpInsertarCliente 'Cliente', 'España', '121212'

INSERT INTO Clientes (nombre, direccion, telefono) VALUES ('Cynthia', 'España', '232323')
