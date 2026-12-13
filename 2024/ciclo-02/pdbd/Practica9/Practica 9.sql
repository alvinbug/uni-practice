CREATE DATABASE practica9;
GO

USE practica9;
GO

CREATE TABLE empleado (
    IDEmpleado INT PRIMARY KEY,
    Apellido VARCHAR(50),
    IDDepartamento INT,
    Salario DECIMAL(10, 2)
);
GO

CREATE TABLE departamento (
    IDDepartamento INT PRIMARY KEY,
    NombreDepartamento VARCHAR(50),
    Presupuesto DECIMAL(10, 2)
);
GO

INSERT INTO empleado (IDEmpleado, Apellido, IDDepartamento, Salario) VALUES
(6, 'Andrade', 31, 555000.00),
(1, 'Zolano', 34, 50000.00),
(2, 'Jordán', 33, 60000.00),
(3, 'Róbinson', 34, 52000.00),
(4, 'Steinberg', 33, 58000.00),
(5, 'Andrade', 31, 55000.00);
GO

INSERT INTO departamento (IDDepartamento, NombreDepartamento, Presupuesto) VALUES
(34, 'Producción', 200000.00),
(33, 'Ingeniería', 250000.00),
(31, 'Ventas', 150000.00);
GO


--THETA JOIN

SELECT * FROM empleado e
INNER JOIN departamento d ON e.Salario < d.Presupuesto;

--EQUI JOIN
SELECT e.IDEmpleado, e.Apellido, d.NombreDepartamento FROM empleado e
INNER JOIN departamento d ON e.IDDepartamento = d.IDDepartamento


--NATURAL JOIN
SELECT * FROM empleado e
INNER JOIN departamento d ON e.IDDepartamento = d.IDDepartamento;


-------------------------------------------------------------------------------

CREATE TABLE ventas (
    IDVenta INT PRIMARY KEY,
    Monto DECIMAL(10, 2)
);
GO

CREATE TABLE descuentos (
    IDDescuento INT PRIMARY KEY,
    MontoMinimo DECIMAL(10, 2),
    MontoMaximo DECIMAL(10, 2),
    PorcentajeDescuento DECIMAL(5, 2)
);
GO

INSERT INTO ventas (IDVenta, Monto) VALUES
(1, 50.00),
(2, 150.00),
(3, 75.00),
(4, 200.00),
(5, 300.00),
(6, 10.00),   -- Producto fuera del rango de descuentos
(7, 501.00);  -- Producto en el rango más alto
GO

INSERT INTO descuentos (IDDescuento, MontoMinimo, MontoMaximo, PorcentajeDescuento) VALUES
(1, 15.00, 100.00, 5.00),    -- $5 de descuento para montos de 15 a 100
(2, 100.01, 200.00, 10.00),  -- $10 de descuento para montos de 100.01 a 200
(3, 200.01, 500.00, 15.00);   -- $15 de descuento para montos de 200.01 a 500
GO


--THETA JOIN
SELECT * FROM ventas v
INNER JOIN descuentos d 
ON v.Monto >= d.MontoMinimo AND v.Monto <= d.MontoMaximo;


--
SELECT * FROM ventas v
LEFT JOIN descuentos d 
ON v.Monto >= d.MontoMinimo AND v.Monto <= d.MontoMaximo
WHERE d.IDDescuento IS NULL;


--------------------------------------------------------------------------------------------

CREATE TABLE person (
    id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    rooms INT,
    min_price DECIMAL(10, 2),
    max_price DECIMAL(10, 2),
    apartment_id INT
);
GO

CREATE TABLE apartment (
    id INT PRIMARY KEY,
    rooms INT,
    price DECIMAL(10, 2),
    city VARCHAR(50)
);
GO

INSERT INTO person (id, first_name, last_name, min_price, max_price, apartment_id) VALUES
(1, 'Anne', 'Miller', 40000, 150000, 2),
(2, 'John', 'Harris', 20000, 50000, 2),
(3, 'Michael', 'Moore', 200000, 300000, 6),
(4, 'Oliver', 'Watson', 30000, 100000, 7);

INSERT INTO apartment (id, price, city) VALUES
(1, 30000, 'Houston'),
(2, 45000, 'Dallas'),
(3, 125000, 'Chicago'),
(4, 245000, 'Los Angeles'),
(5, 340000, 'San Jose'),
(6, 220000, 'San Diego'),
(7, 36000, 'Cleveland');
GO


SELECT p.first_name, p.last_name, min_price, max_price, price, city
FROM person p
JOIN apartment a
ON a.id ! = p.apartment_id
AND a.price BETWEEN p.min_price AND p.max_price
ORDER BY
p.last_name

-------------------------------------------------------------------------------------------