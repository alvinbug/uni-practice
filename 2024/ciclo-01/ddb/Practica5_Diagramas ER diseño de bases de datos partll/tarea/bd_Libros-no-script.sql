CREATE DATABASE db_Libros;

USE db_Libros;

CREATE TABLE tbl_Libros (
    IdLibro INT PRIMARY KEY,
    Titulo NVARCHAR(100),
    Autor NVARCHAR(100),
    Precio DECIMAL(10, 2),
    Stock INT
);


CREATE TABLE tbl_Clientes (
    IdCliente INT PRIMARY KEY,
    Nombre NVARCHAR(50),
    Apellido NVARCHAR(50),
    Email NVARCHAR(100)
);


CREATE TABLE tbl_Pedidos (
    IdPedido INT PRIMARY KEY,
    IdCliente INT,
    IdLibro INT,
    Cantidad INT,
    Fecha DATE,
    FOREIGN KEY (IdCliente) REFERENCES tbl_Clientes(IdCliente),
    FOREIGN KEY (IdLibro) REFERENCES tbl_Libros(IdLibro)
);
