--creacion base de datos
CREATE DATABASE Clinica

--usar base de datos
use Clinica

--creando tablas
CREATE TABLE Empleados(
	EmpleadoID int identity(1,1) primary key,
	Nombre nvarchar(50),
	Apellido nvarchar(50),
	Cargo nvarchar(50)
);

INSERT INTO Empleados (Nombre, Apellido, Cargo) VALUES ('Alexander','Campos','Employees')
,('Ana','Garcia','Empleado')

CREATE TABLE Clientes(
	ClientesID int primary key identity(1,1),
	nombre nvarchar(50),
	apellido nvarchar(50),
	direccion nvarchar(50)
);

INSERT INTO Clientes (nombre, apellido, direccion) VALUES ('Lucia','Gomez','El salvador')
,('Pablo','Gonzalez','Costa Rica'), ('Sofia','Martinez','Mexico')

CREATE TABLE Provedores (
	ProveedorID int primary key identity(1,1),
	Nombre nvarchar(50),
	Direccion nvarchar(100)
)

INSERT INTO Provedores(Nombre, Direccion) VALUES ('Farmaceutica ABC','San Salvador'),
('Distribuidora ABC','San Miguel'),
('Sumnistros Medicos','Usulutan')

CREATE TABLE Medicamentos (
	MedicamentoID int primary key identity(1,1),
	Nombre nvarchar(50),
	Descripcion nvarchar(150),
	Precio decimal(10,2),
	ProveedorID int foreign key REFERENCES Provedores(ProveedorID)
)

select * from Medicamentos

DELETE Medicamentos
WHERE MedicamentoID=12

INSERT INTO Medicamentos (Nombre, Descripcion, Precio, ProveedorID) VALUES
--estos atributos son referenciados y guardados con el id numero 1 que le pertenece al proveedor con el ID 1
-- que es ('Farmaceutica ABC','San Salvador')
('acetaminofen','acetaminofen', 1.25, 1),
('dolofin','dolofin', 1.55, 1),
('medicamento3','medicamento3', 1.75, 1),

--estos atributos son refenciados y guardados con el id numero 2 que le pertenece al proveedor con el ID 1
-- que es ('Distribuidora ABC','San Miguel')

('Paracetamol','Paracetamol', 2.10, 2),
('ParacetamolFuerte','ParacetamolFuerte', 2.50, 2),
('Paracetamol','Paracetamol', 2.10, 2),

--estos atributos son refenciados y guardados con el id numero 3 que le pertenece al proveedor con el ID 1
-- que es ('Sumnistros Medicos','Usulutan')

('VitaminaB','VitaminaB', 3.10, 3),
('VitaminaC','VitaminaC', 6.10, 3),
('VitaminaE','VitaminaE', 4.10, 3)

UPDATE Medicamentos set Nombre='VitaminaA'
WHERE MedicamentoID=7

UPDATE Medicamentos set Descripcion='Producto de Vitaminas laboratorio Paracetamol'
WHERE MedicamentoID=7

select * from Medicamentos

UPDATE Medicamentos set Precio=8.50
WHERE MedicamentoID=7

UPDATE Medicamentos set Nombre='VitaminasFA', Descripcion='Productos Farmaceuticos de Vitaminas', Precio=9.50
WHERE MedicamentoID=6

CREATE TABLE Ventas (
	VentasID int identity(1,1) primary key,
	ClienteID int foreign key REFERENCES Clientes(ClientesID),
	EmpleadoID int foreign key REFERENCES Empleados(EmpleadoID),
	FechaVenta DATE
)

INSERT INTO Ventas (ClienteID, EmpleadoID, FechaVenta) VALUES
(1,1, '2024-03-28'),(2,2,'2024-03-29'),(2,2,'2024-03-30')

select * from Clientes, Empleados

SELECT * FROM Medicamentos


--consultas basicas SQL SERVER

--consulta #1 esta consulta muestra el nombre y el apellido del Empleado por ID

SELECT Nombre, Apellido
FROM Empleados
WHERE EmpleadoID = 2


--consulta #2 esta consulta muestra el nombre del medicamento y los medicamentos donde su precio son mayores a 3$ en efectivo

SELECT Nombre, Precio
FROM Medicamentos
WHERE Precio >= 2

--mayor que >
--menor que <
--igual o mayor que >=
--igual o menor que <=

--consulta #3 esta consulta obtiene el nombre del proveedor por direccion
SELECT Nombre
FROM Provedores
WHERE Direccion = 'San Miguel'

select * from Provedores

insert into Provedores (Nombre, Direccion) VALUES ('FARMACIA Hernandez', 'San Miguel')


--consulta #4 (INNER JOIN consulta) Mostrar por nombre y apellido del cliente las ventas realizadas por fecha sean mayores a 2024-03-23

SELECT nombre, apellido, FechaVenta
FROM Clientes AS A
INNER JOIN Ventas AS B ON A.ClientesID = B.ClienteID
WHERE FechaVenta <= '2024-03-23'

select * from Clientes
select * from Ventas


--consulta #5 (de 2 INNER JOIN consulta) mostrar nada mas el nombre, apellido, cargo y fecha de venta que hizo un empleado

SELECT Nombre, Apellido, Cargo, FechaVenta
FROM Empleados, Ventas
WHERE Ventas.EmpleadoID=2


--consulta #6 (INNER JOIN) mostrar nombre, descripcion, precio y nombre del proveedor

SELECT A.Nombre, Descripcion, Precio, B.Nombre
FROM Medicamentos AS A
INNER JOIN Provedores AS B ON B.ProveedorID = A.ProveedorID


--consulta #7 (INNER JOIN + GROUP BY) mostrar medicamentos especificacmente obtener precio total de costos

SELECT SUM(Precio) as 'Total de ventas' , B.Nombre
FROM Medicamentos AS A
INNER JOIN Provedores AS B ON B.ProveedorID = A.ProveedorID
GROUP BY B.Nombre


SELECT * FROM Medicamentos
select * from Provedores