create database dbrestaurante

use dbrestaurante

create table reserva(
idReserva int primary key,
);

insert into reserva (idReserva) values (1),
			(2),(3),(4),(6)




select* from reserva


create table cliente (
idCliente int primary key identity(1,1),
nombre nvarchar(50),
apellido nvarchar(50),
ReservaID int foreign key references reserva(idReserva)
)


--no usar
create table OrdenPedido(
idPedido int identity(1,1)primary key,
numeroPedido int,
descripcionPedido nvarchar(200),
ClienteID int foreign key references cliente(idCliente)
)


insert into reserva (idReserva) values (5),(7)


insert into cliente (nombre, apellido, ReservaID) values
('Alvin', 'Rosales', 5),
('Ezequiel', 'Rosales',6),
('Keyri', 'Hernandez', 7)

select nombre, apellido
from cliente 
where idCliente = 3

select nombre, apellido, idCliente
from cliente 
where idCliente = 2


create table Productos(
id int primary key identity(1,1),
nombreProducto nvarchar (20),
descripcion nvarchar(100),
costoProducto int,
idclienteCompra int foreign key references cliente(idCliente)
)


--insertar datos a la tabla productos
insert into Productos(nombreProducto, descripcion, costoProducto, idclienteCompra) values ('manzana', 'roja', 2, 1)
insert into Productos(nombreProducto, descripcion, costoProducto, idclienteCompra) values ('pera', 'verder', 3, 2)
insert into Productos(nombreProducto, descripcion, costoProducto, idclienteCompra) values ('pan','dulce', 4, 3)


--obteer datos de compras realizadas por un usuario 
select A.nombre, A.apellido, A.idCliente, B.costoProducto, B.nombreProducto, B.descripcion
from cliente as A
inner join Productos as B on A.idCliente = B.idclienteCompra
where idCliente=1


--total compras por el id
select A.nombre, A.apellido, A.idCliente, SUM(B.costoProducto) as 'totalComprado'
from cliente as A
inner join Productos as B on A.idCliente = B.idclienteCompra
where idCliente=2
group by A.nombre, A.apellido, A.idCliente





