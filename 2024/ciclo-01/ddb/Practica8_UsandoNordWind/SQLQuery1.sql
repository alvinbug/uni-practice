use Northwind

--Consulta #1 mostrar el nombre de la compañia y el contacto del cliente

select CompanyName, ContactName
from Customers


--Consulta #2 mostrar el nombre del producto, las unidades disponibles en stock, donde las unidades disponibles tienen que ser mayor a 10

select ProductName, UnitsInStock
from Products
where UnitsInStock < 10


--Consulta #3 vamos a contar el numero total de empleados

select COUNT(*) AS TotalEmpleados
from Employees

select * from Employees


--Consulta #4 vamos a mostrar el nombre del producto y el precio unitario de manera ascendente

select ProductName, UnitPrice
from Products
ORDER BY UnitPrice
DESC


--Consulta #5 mostrar el nombre del producto, el nombre de la categoria y el nombre de la compañia

select p.ProductName, c.CategoryName, s.CompanyName
from Products p
inner join Categories c on p.CategoryID = c.CategoryID
inner join Suppliers s on p.SupplierID = s.SupplierID


select * from Products
select * from Categories
select * from Suppliers


--Consulta #6 mostrar el total o cantidad total de unidades vendidas por producto

select * from Products
select * from [Order Details]


select p.ProductName, SUM(e.Quantity) AS TotalVentas
from Products p
inner join [Order Details] e on p.ProductID = e.ProductID
GROUP BY p.ProductName


--Cosnulta #7 mostrar el nombre del producto, nombre de la categoria, el precio unitario, mostrar el total de unidades vendidas el cual sea mayor a 20 unidades

select * from Products

select * from Categories

select * from [Order Details]

select p.ProductName, c.CategoryName, o.UnitPrice, SUM(o.Quantity) AS totaldeunidadesVendidasPorProducto
from Products p
inner join Categories c on p.CategoryID = c.CategoryID
inner join [Order Details] o on p.ProductID = o.ProductID
WHERE o.UnitPrice > 20
GROUP BY p.ProductName, c.CategoryName, o.UnitPrice
ORDER BY UnitPrice DESC


--Consulta #8 mostrar el nombre del producto, el del proveedor, el total de unidades en stock y hacer un where en country a USA, UK Y Spain
--una restricción el cual el total del stock sea mayor a 50

select p.ProductName as 'nombre del producto', s.CompanyName as 'nombre de la compañia' , p.UnitsInStock as 'unidades en stock', s.Country as 'pais'
from Products p
inner join Suppliers s on p.SupplierID = s.SupplierID
WHERE s.Country = 'USA' and p.UnitsInStock > 50


select * from Products
select * from Suppliers

select
from Products p
inner join Suppliers
inner join Shippers
inner join Invoices

select * from Products
select * from Region
select * from Shippers
select * from [Order Details]
select * from Invoices
select * from Orders
select * from Suppliers