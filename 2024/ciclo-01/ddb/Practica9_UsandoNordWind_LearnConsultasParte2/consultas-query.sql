-- usar base de datos de northwind
use Northwind

/*Consulta #1 obtener el numero de productos por categoria y se va a filtrar
solas las categorias con mas de 10 productos*/

select CategoryName, COUNT(*) AS 'Numero de productos'
from Products p
inner join Categories c ON p.CategoryID = c.CategoryID
GROUP BY CategoryName
HAVING COUNT(*) > 5

/*tablas usadas para esta consulta numero #1*/
select * from Products
select * from Categories


/*Consulta #2 hacer una consulta en la cual la cantidad de pedidos por mes y año
filtrar solo los años en la cual los pedidos hayan sido mayor 30*/

select YEAR(OrderDate) as 'pedido del año', MONTH(OrderDate) as 'pedido del mes', count(*) AS OrderCount
from Orders
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
having count(*) > 30
order by [pedido del año], [pedido del mes];


/*Tabla a usar consulta #2*/
select * from Orders


/*Consulta #3 hacer una consulta para obtener los productos por categoria descontinuados donde todas las categorias deban
tener almenos un producto para no ser descontinuado*/

select e.CategoryName, COUNT(case WHEN Discontinued = 1 then 1 end) AS 'productos descontinuados'
from Products z
inner join Categories e on z.CategoryID = e.CategoryID
GROUP BY e.CategoryName
having count(case WHEN Discontinued = 1 then 1 end) > 0

/*Tablas usadas para la consulta numero #3*/
select * from Products
select * from Categories


/*Consulta #4 hacer una consulta con 4 inner joins mandar a llamar los atributos
p.ProductName, p.QuantityPerUnit, c.CategoryName, c.Description, s.CompanyName, s.ContactName, s.Region, s.Address,
p.UnitPrice, o.UnitPrice
y nombrarlos al español
*/
select p.ProductName AS 'Nombre del producto', p.QuantityPerUnit AS 'cantidad por unidad', c.CategoryName AS 'nombre de categoria',
c.Description AS 'descripción', s.CompanyName AS 'nombre de la compañia',
s.ContactName AS 'nombre contacto', s.Region AS 'Región', s.Address AS 'dirección',
p.UnitPrice AS 'precio por unidad de tbl_productos', o.UnitPrice AS 'precio por unidad de tbl_OrderDetails'
from Products p
inner join Categories c on p.CategoryID = c.CategoryID
inner join Suppliers s on p.SupplierID = s.SupplierID
inner join [Order Details] o on o.ProductID = p.ProductID


/*Tablas utilizadas para esta consulta #4*/
select * from Products
select * from Categories
select * from Suppliers
select * from [Order Details]


/*Consulta numero #5
usando la clausula CASE mostrar la categoria basada en el precio unitario y se va ha imprimir en un atributo
que se genera en la consulta
en este caso imprimir las siguientes condiciones
caro
barato
normal
*/

select ProductName, UnitPrice,
	CASE
		WHEN UnitPrice < 10 THEN 'barato'
		WHEN UnitPrice >= 10 and UnitPrice < 50 THEN 'precio normal'
		ELSE 'caro'
	END AS Categoria
from Products

/*Tablas usadas para esta consulta*/
select * from Products