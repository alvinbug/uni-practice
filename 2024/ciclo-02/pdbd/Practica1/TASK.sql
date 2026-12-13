CREATE DATABASE Practica1BD
USE Practica1BD

CREATE TABLE Departmento (
    DepartmentoID INT PRIMARY KEY IDENTITY(1,1),
    DepartmentoNombre NVARCHAR(50) NOT NULL
);

ALTER TABLE Departmento
ADD DepartamentoDireccion NVARCHAR(100);
GO

TRUNCATE TABLE Departmento;
GO

EXEC sp_rename 'Departmento', 'NuevaTabla_Departmento';
GO

DROP TABLE NuevaTabla_Departmento;
GO