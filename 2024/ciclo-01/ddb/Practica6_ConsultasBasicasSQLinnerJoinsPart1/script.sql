USE [master]
GO
/****** Object:  Database [dbrestaurante]    Script Date: 26/3/2024 13:12:03 ******/
CREATE DATABASE [dbrestaurante]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'dbrestaurante', FILENAME = N'C:\SQLData\dbrestaurante.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'dbrestaurante_log', FILENAME = N'C:\SQLData\Logs\dbrestaurante_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [dbrestaurante] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [dbrestaurante].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [dbrestaurante] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [dbrestaurante] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [dbrestaurante] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [dbrestaurante] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [dbrestaurante] SET ARITHABORT OFF 
GO
ALTER DATABASE [dbrestaurante] SET AUTO_CLOSE ON 
GO
ALTER DATABASE [dbrestaurante] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [dbrestaurante] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [dbrestaurante] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [dbrestaurante] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [dbrestaurante] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [dbrestaurante] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [dbrestaurante] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [dbrestaurante] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [dbrestaurante] SET  ENABLE_BROKER 
GO
ALTER DATABASE [dbrestaurante] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [dbrestaurante] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [dbrestaurante] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [dbrestaurante] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [dbrestaurante] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [dbrestaurante] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [dbrestaurante] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [dbrestaurante] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [dbrestaurante] SET  MULTI_USER 
GO
ALTER DATABASE [dbrestaurante] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [dbrestaurante] SET DB_CHAINING OFF 
GO
ALTER DATABASE [dbrestaurante] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [dbrestaurante] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [dbrestaurante] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [dbrestaurante] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [dbrestaurante] SET QUERY_STORE = ON
GO
ALTER DATABASE [dbrestaurante] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [dbrestaurante]
GO
/****** Object:  Table [dbo].[cliente]    Script Date: 26/3/2024 13:12:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[cliente](
	[idCliente] [int] IDENTITY(1,1) NOT NULL,
	[nombre] [nvarchar](50) NULL,
	[apellido] [nvarchar](50) NULL,
	[ReservaID] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[idCliente] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Productos]    Script Date: 26/3/2024 13:12:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Productos](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[nombreProducto] [nvarchar](20) NULL,
	[descripcion] [nvarchar](100) NULL,
	[costoProducto] [int] NULL,
	[idclienteCompra] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[reserva]    Script Date: 26/3/2024 13:12:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[reserva](
	[idReserva] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[idReserva] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[cliente] ON 
GO
INSERT [dbo].[cliente] ([idCliente], [nombre], [apellido], [ReservaID]) VALUES (1, N'Alvin', N'Rosales', 5)
GO
INSERT [dbo].[cliente] ([idCliente], [nombre], [apellido], [ReservaID]) VALUES (2, N'Ezequiel', N'Rosales', 6)
GO
INSERT [dbo].[cliente] ([idCliente], [nombre], [apellido], [ReservaID]) VALUES (3, N'Keyri', N'Hernandez', 7)
GO
SET IDENTITY_INSERT [dbo].[cliente] OFF
GO
SET IDENTITY_INSERT [dbo].[Productos] ON 
GO
INSERT [dbo].[Productos] ([id], [nombreProducto], [descripcion], [costoProducto], [idclienteCompra]) VALUES (1, N'manzana', N'roja', 2, 1)
GO
INSERT [dbo].[Productos] ([id], [nombreProducto], [descripcion], [costoProducto], [idclienteCompra]) VALUES (2, N'pera', N'verder', 3, 2)
GO
INSERT [dbo].[Productos] ([id], [nombreProducto], [descripcion], [costoProducto], [idclienteCompra]) VALUES (3, N'pan', N'dulce', 4, 3)
GO
SET IDENTITY_INSERT [dbo].[Productos] OFF
GO
INSERT [dbo].[reserva] ([idReserva]) VALUES (1)
GO
INSERT [dbo].[reserva] ([idReserva]) VALUES (2)
GO
INSERT [dbo].[reserva] ([idReserva]) VALUES (3)
GO
INSERT [dbo].[reserva] ([idReserva]) VALUES (4)
GO
INSERT [dbo].[reserva] ([idReserva]) VALUES (5)
GO
INSERT [dbo].[reserva] ([idReserva]) VALUES (6)
GO
INSERT [dbo].[reserva] ([idReserva]) VALUES (7)
GO
ALTER TABLE [dbo].[cliente]  WITH CHECK ADD FOREIGN KEY([ReservaID])
REFERENCES [dbo].[reserva] ([idReserva])
GO
ALTER TABLE [dbo].[Productos]  WITH CHECK ADD FOREIGN KEY([idclienteCompra])
REFERENCES [dbo].[cliente] ([idCliente])
GO
USE [master]
GO
ALTER DATABASE [dbrestaurante] SET  READ_WRITE 
GO
