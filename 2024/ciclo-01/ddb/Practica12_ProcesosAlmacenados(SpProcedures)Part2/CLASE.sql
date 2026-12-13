CREATE DATABASE practica12

use practica12

--Creamos la tabla Categorias

CREATE TABLE Categorias
(
	idCategoria int primary key identity(1,1),
	nombreCategoria nvarchar(50)
)


--Creamos la tabla SubCategorias

CREATE TABLE SubCategorias
(
	idSubCategoria int primary key identity(1,1),
	nombreSubCategoria nvarchar(50),
	idSub int foreign key references Categorias(idCategoria)
)


--Creamos la tabla Productos

CREATE TABLE Productos
(
	idProdutos int primary key identity(1,1),
	nombreProducto nvarchar(50),
	descripcion nvarchar(50),
	precio money,
	idProductos int foreign key references SubCategorias(idSubCategoria)
)


--Creamos el procedimiento de insertar datos a las tablas

CREATE OR ALTER PROCEDURE spInsertCategoriaYSubCategoriaYProductos
@nameCategory nvarchar(50),
@nameSubCategory nvarchar(50),
@idCategory int,
@nameproduct nvarchar(50),
@data nvarchar(100),
@price money,
@idSub int
AS
BEGIN

INSERT INTO Categorias(nombreCategoria) VALUES (@nameCategory)

INSERT INTO SubCategorias(nombreSubCategoria, idSub) VALUES (@nameSubCategory,@idCategory )

INSERT INTO Productos(nombreProducto, descripcion, precio, idProductos) VALUES (@nameproduct, @data, @price, @idSub)


SELECT c.nombreCategoria, s.nombreSubCategoria, p.nombreProducto
FROM Categorias c
INNER JOIN SubCategorias s on s.idSub = c.idCategoria
INNER JOIN Productos p on p.idProductos = s.idSubCategoria
END


EXEC spInsertCategoriaYSubCategoriaYProductos 'telefono', 'Apple', 1, 'IPhone 11', 'Telefono chido', 699, 1


--Creamos el procedimento para editar los datos de las tablas

CREATE OR ALTER PROCEDURE SpUpdateProducts
@nameproduct nvarchar(50),
@data nvarchar(100),
@price money,
@idProducto int
AS
BEGIN 
UPDATE Productos set nombreProducto = @nameproduct, descripcion = @data, precio = @price
	WHERE idProductos = @idProducto

SELECT * FROM Productos
END

EXEC SpUpdateProducts 'IPhone 12', 'Telefono de Apple', 2500, 2


--Creamos el procedimieno para eliminar los datos de la tabla
--Primera Forma

CREATE OR ALTER PROCEDURE spDeleteProductos
@idProducto int 

AS
BEGIN
	DELETE Productos
	WHERE idProductos = @idProducto
END 

EXEC spDeleteProductos 1

SELECT * FROM Productos


--Creamos el procedimieno para eliminar los datos de la tabla
--Segunda Forma

CREATE OR ALTER PROCEDURE spDeleteCategoriaYSubCategoriaYProductos
@idSubCategoria int 

AS
BEGIN
	DELETE Productos
	WHERE idProductos = @idSubCategoria

	DECLARE @Cateoria int;
	SELECT @Cateoria = idSub
	FROM SubCategorias
	WHERE idSub = @idSubCategoria


	DELETE  FROM SubCategorias
	WHERE  idSub = @idSubCategoria

	DELETE FROM Categorias
	WHERE idCategoria = @Cateoria

	SELECT c.nombreCategoria, s.nombreSubCategoria, p.nombreProducto
	FROM Categorias c
	INNER JOIN SubCategorias s on s.idSub = c.idCategoria
	INNER JOIN Productos p on p.idProductos = s.idSubCategoria

END

EXEC spDeleteCategoriaYSubCategoriaYProductos 1

SELECT * FROM Categorias, SubCategorias, Productos


--Creamos la tabla Usuarios

CREATE TABLE Usuarios
(
	idUsuario int primary key identity (1,1),
	nombreCompleto nvarchar(75),
	direccion nvarchar(100),
	Telefono int,
	FechaNacimiento date

)


--Procedimiento para insertar Usuario

ALTER PROCEDURE SpInsertUsusario
@FullName nvarchar(75),
@address nvarchar (100),
@NumberPhone int,
@BirtDate date
AS
BEGIN
	
	INSERT INTO  Usuarios(nombreCompleto,direccion,Telefono,FechaNacimiento) 
	VALUES (@FullName, @address,@NumberPhone,@BirtDate)
	SELECT * FROM Usuarios
END

EXEC SpInsertUsusario 'Alvin Rosales', 'El Salvador, Usulutan, Santiago de maria, jocote', 0000000, '12-03-1890'




















-- Eliminar todos los datos de la tabla Productos
DELETE FROM Productos;

-- Reiniciar el identificador automático de la tabla Productos
DBCC CHECKIDENT ('Productos', RESEED, 0);

-- Eliminar todos los datos de la tabla SubCategorias
DELETE FROM SubCategorias;

-- Reiniciar el identificador automático de la tabla SubCategorias
DBCC CHECKIDENT ('SubCategorias', RESEED, 0);

-- Eliminar todos los datos de la tabla Categorias
DELETE FROM Categorias;

-- Reiniciar el identificador automático de la tabla Categorias
DBCC CHECKIDENT ('Categorias', RESEED, 0);

-- Eliminar todos los datos de la tabla Usuarios
DELETE FROM Usuarios;

-- Reiniciar el identificador automático de la tabla Usuarios
DBCC CHECKIDENT ('Usuarios', RESEED, 0);
