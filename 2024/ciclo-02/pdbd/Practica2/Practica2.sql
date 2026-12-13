-- Creación de la base de datos PracticaDos
CREATE DATABASE PracticaDos;
GO

-- Seleccionar la base de datos creada para su uso
USE PracticaDos;
GO

-- Creación de la tabla Alumno con sus columnas y la restricción PRIMARY KEY
CREATE TABLE Alumno (
    id_alumno INT PRIMARY KEY,  
    nombre_alumno VARCHAR(100) NOT NULL,  
    edad INT
);

-- Creación de la tabla Curso con sus columnas y la restricción PRIMARY KEY y FOREIGN KEY
CREATE TABLE Curso (
    id_curso INT PRIMARY KEY,  
    nombre_curso VARCHAR(100) NOT NULL,  
    id_alumno INT,
    FOREIGN KEY (id_alumno) REFERENCES Alumno(id_alumno)  
);

-- Alteración de la tabla Alumno para añadir una restricción de unicidad en la columna nombre_alumno
ALTER TABLE Alumno
ADD CONSTRAINT unique_nombre_alumno UNIQUE (nombre_alumno);  

-- Eliminación de la restricción de unicidad en la columna nombre_alumno de la tabla Alumno
ALTER TABLE Alumno
DROP INDEX unique_nombre_alumno;  
