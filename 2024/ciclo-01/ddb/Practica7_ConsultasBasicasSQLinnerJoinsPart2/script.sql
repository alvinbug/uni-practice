USE [master]
GO
/****** Object:  Database [Clinica]    Script Date: 26/3/2024 18:41:14 ******/
CREATE DATABASE [Clinica]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'Clinica', FILENAME = N'C:\SQLData\Clinica.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'Clinica_log', FILENAME = N'C:\SQLData\Logs\Clinica_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [Clinica] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [Clinica].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [Clinica] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [Clinica] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [Clinica] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [Clinica] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [Clinica] SET ARITHABORT OFF 
GO
ALTER DATABASE [Clinica] SET AUTO_CLOSE ON 
GO
ALTER DATABASE [Clinica] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [Clinica] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [Clinica] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [Clinica] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [Clinica] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [Clinica] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [Clinica] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [Clinica] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [Clinica] SET  ENABLE_BROKER 
GO
ALTER DATABASE [Clinica] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [Clinica] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [Clinica] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [Clinica] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [Clinica] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [Clinica] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [Clinica] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [Clinica] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [Clinica] SET  MULTI_USER 
GO
ALTER DATABASE [Clinica] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [Clinica] SET DB_CHAINING OFF 
GO
ALTER DATABASE [Clinica] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [Clinica] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [Clinica] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [Clinica] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [Clinica] SET QUERY_STORE = ON
GO
ALTER DATABASE [Clinica] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [Clinica]
GO
/****** Object:  Table [dbo].[Clientes]    Script Date: 26/3/2024 18:41:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Clientes](
	[ClientesID] [int] IDENTITY(1,1) NOT NULL,
	[nombre] [nvarchar](50) NULL,
	[apellido] [nvarchar](50) NULL,
	[direccion] [nvarchar](50) NULL,
PRIMARY KEY CLUSTERED 
(
	[ClientesID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Empleados]    Script Date: 26/3/2024 18:41:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Empleados](
	[EmpleadoID] [int] IDENTITY(1,1) NOT NULL,
	[Nombre] [nvarchar](50) NULL,
	[Apellido] [nvarchar](50) NULL,
	[Cargo] [nvarchar](50) NULL,
PRIMARY KEY CLUSTERED 
(
	[EmpleadoID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Medicamentos]    Script Date: 26/3/2024 18:41:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Medicamentos](
	[MedicamentoID] [int] IDENTITY(1,1) NOT NULL,
	[Nombre] [nvarchar](50) NULL,
	[Descripcion] [nvarchar](150) NULL,
	[Precio] [decimal](10, 2) NULL,
	[ProveedorID] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[MedicamentoID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Provedores]    Script Date: 26/3/2024 18:41:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Provedores](
	[ProveedorID] [int] IDENTITY(1,1) NOT NULL,
	[Nombre] [nvarchar](50) NULL,
	[Direccion] [nvarchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[ProveedorID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Ventas]    Script Date: 26/3/2024 18:41:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Ventas](
	[VentasID] [int] IDENTITY(1,1) NOT NULL,
	[ClienteID] [int] NULL,
	[EmpleadoID] [int] NULL,
	[FechaVenta] [date] NULL,
PRIMARY KEY CLUSTERED 
(
	[VentasID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Clientes] ON 
GO
INSERT [dbo].[Clientes] ([ClientesID], [nombre], [apellido], [direccion]) VALUES (1, N'Lucia', N'Gomez', N'El salvador')
GO
INSERT [dbo].[Clientes] ([ClientesID], [nombre], [apellido], [direccion]) VALUES (2, N'Pablo', N'Gonzalez', N'Costa Rica')
GO
INSERT [dbo].[Clientes] ([ClientesID], [nombre], [apellido], [direccion]) VALUES (3, N'Sofia', N'Martinez', N'Mexico')
GO
SET IDENTITY_INSERT [dbo].[Clientes] OFF
GO
SET IDENTITY_INSERT [dbo].[Empleados] ON 
GO
INSERT [dbo].[Empleados] ([EmpleadoID], [Nombre], [Apellido], [Cargo]) VALUES (1, N'Alexander', N'Campos', N'Employees')
GO
INSERT [dbo].[Empleados] ([EmpleadoID], [Nombre], [Apellido], [Cargo]) VALUES (2, N'Ana', N'Garcia', N'Empleado')
GO
SET IDENTITY_INSERT [dbo].[Empleados] OFF
GO
SET IDENTITY_INSERT [dbo].[Medicamentos] ON 
GO
INSERT [dbo].[Medicamentos] ([MedicamentoID], [Nombre], [Descripcion], [Precio], [ProveedorID]) VALUES (1, N'acetaminofen', N'acetaminofen', CAST(1.25 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[Medicamentos] ([MedicamentoID], [Nombre], [Descripcion], [Precio], [ProveedorID]) VALUES (2, N'dolofin', N'dolofin', CAST(1.55 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[Medicamentos] ([MedicamentoID], [Nombre], [Descripcion], [Precio], [ProveedorID]) VALUES (3, N'medicamento3', N'medicamento3', CAST(1.75 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[Medicamentos] ([MedicamentoID], [Nombre], [Descripcion], [Precio], [ProveedorID]) VALUES (4, N'Paracetamol', N'Paracetamol', CAST(2.10 AS Decimal(10, 2)), 2)
GO
INSERT [dbo].[Medicamentos] ([MedicamentoID], [Nombre], [Descripcion], [Precio], [ProveedorID]) VALUES (5, N'ParacetamolFuerte', N'ParacetamolFuerte', CAST(2.50 AS Decimal(10, 2)), 2)
GO
INSERT [dbo].[Medicamentos] ([MedicamentoID], [Nombre], [Descripcion], [Precio], [ProveedorID]) VALUES (6, N'VitaminasFA', N'Productos Farmaceuticos de Vitaminas', CAST(9.50 AS Decimal(10, 2)), 2)
GO
INSERT [dbo].[Medicamentos] ([MedicamentoID], [Nombre], [Descripcion], [Precio], [ProveedorID]) VALUES (7, N'VitaminaA', N'Producto de Vitaminas laboratorio Paracetamol', CAST(8.50 AS Decimal(10, 2)), 3)
GO
INSERT [dbo].[Medicamentos] ([MedicamentoID], [Nombre], [Descripcion], [Precio], [ProveedorID]) VALUES (8, N'VitaminaC', N'VitaminaC', CAST(6.10 AS Decimal(10, 2)), 3)
GO
INSERT [dbo].[Medicamentos] ([MedicamentoID], [Nombre], [Descripcion], [Precio], [ProveedorID]) VALUES (9, N'VitaminaE', N'VitaminaE', CAST(4.10 AS Decimal(10, 2)), 3)
GO
SET IDENTITY_INSERT [dbo].[Medicamentos] OFF
GO
SET IDENTITY_INSERT [dbo].[Provedores] ON 
GO
INSERT [dbo].[Provedores] ([ProveedorID], [Nombre], [Direccion]) VALUES (1, N'Farmaceutica ABC', N'San Salvador')
GO
INSERT [dbo].[Provedores] ([ProveedorID], [Nombre], [Direccion]) VALUES (2, N'Distribuidora ABC', N'San Miguel')
GO
INSERT [dbo].[Provedores] ([ProveedorID], [Nombre], [Direccion]) VALUES (3, N'Sumnistros Medicos', N'Usulutan')
GO
INSERT [dbo].[Provedores] ([ProveedorID], [Nombre], [Direccion]) VALUES (4, N'FARMACIA Hernandez', N'San Miguel')
GO
SET IDENTITY_INSERT [dbo].[Provedores] OFF
GO
SET IDENTITY_INSERT [dbo].[Ventas] ON 
GO
INSERT [dbo].[Ventas] ([VentasID], [ClienteID], [EmpleadoID], [FechaVenta]) VALUES (1, 1, 1, CAST(N'2024-03-28' AS Date))
GO
INSERT [dbo].[Ventas] ([VentasID], [ClienteID], [EmpleadoID], [FechaVenta]) VALUES (2, 2, 2, CAST(N'2024-03-29' AS Date))
GO
INSERT [dbo].[Ventas] ([VentasID], [ClienteID], [EmpleadoID], [FechaVenta]) VALUES (3, 2, 2, CAST(N'2024-03-30' AS Date))
GO
SET IDENTITY_INSERT [dbo].[Ventas] OFF
GO
ALTER TABLE [dbo].[Medicamentos]  WITH CHECK ADD FOREIGN KEY([ProveedorID])
REFERENCES [dbo].[Provedores] ([ProveedorID])
GO
ALTER TABLE [dbo].[Ventas]  WITH CHECK ADD FOREIGN KEY([ClienteID])
REFERENCES [dbo].[Clientes] ([ClientesID])
GO
ALTER TABLE [dbo].[Ventas]  WITH CHECK ADD FOREIGN KEY([EmpleadoID])
REFERENCES [dbo].[Empleados] ([EmpleadoID])
GO
USE [master]
GO
ALTER DATABASE [Clinica] SET  READ_WRITE 
GO
