CREATE DATABASE NorthWindDW;
GO

USE NorthWindDW;
GO

CREATE TABLE DimCliente (
    ClienteKey INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID NCHAR(5) NOT NULL,
    NombreCliente NVARCHAR(100) NOT NULL,
    Contacto NVARCHAR(100),
    Ciudad NVARCHAR(50),
    Pais NVARCHAR(50)
);
GO

CREATE TABLE DimEmpleado (
    EmpleadoKey INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT NOT NULL,
    NombreEmpleado NVARCHAR(100) NOT NULL,
    Cargo NVARCHAR(100),
    Ciudad NVARCHAR(50),
    Pais NVARCHAR(50)
);
GO

CREATE TABLE DimProducto (
    ProductoKey INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT NOT NULL,
    NombreProducto NVARCHAR(100) NOT NULL,
    Categoria NVARCHAR(100),
    Proveedor NVARCHAR(100),
    PrecioUnitario MONEY,
    Descontinuado BIT
);
GO

CREATE TABLE DimTiempo (
    TiempoKey INT PRIMARY KEY,
    Fecha DATE NOT NULL,
    Anio INT NOT NULL,
    Mes INT NOT NULL,
    NombreMes NVARCHAR(20),
    Dia INT NOT NULL,
    Trimestre INT NOT NULL
);
GO

CREATE TABLE DimTransportista (
    TransportistaKey INT IDENTITY(1,1) PRIMARY KEY,
    ShipperID INT NOT NULL,
    NombreTransportista NVARCHAR(100) NOT NULL,
    Telefono NVARCHAR(50)
);
GO

CREATE TABLE FactVentas (
    VentaKey INT IDENTITY(1,1) PRIMARY KEY,
    ClienteKey INT NOT NULL,
    EmpleadoKey INT NOT NULL,
    ProductoKey INT NOT NULL,
    TiempoKey INT NOT NULL,
    TransportistaKey INT NOT NULL,
    OrderID INT NOT NULL,
    Cantidad INT NOT NULL,
    PrecioUnitario MONEY NOT NULL,
    Descuento FLOAT NOT NULL,
    VentaBruta MONEY NOT NULL,
    MontoDescuento MONEY NOT NULL,
    VentaNeta MONEY NOT NULL,
    CostoEnvio MONEY,

    CONSTRAINT FK_FactVentas_DimCliente 
        FOREIGN KEY (ClienteKey) REFERENCES DimCliente(ClienteKey),

    CONSTRAINT FK_FactVentas_DimEmpleado 
        FOREIGN KEY (EmpleadoKey) REFERENCES DimEmpleado(EmpleadoKey),

    CONSTRAINT FK_FactVentas_DimProducto 
        FOREIGN KEY (ProductoKey) REFERENCES DimProducto(ProductoKey),

    CONSTRAINT FK_FactVentas_DimTiempo 
        FOREIGN KEY (TiempoKey) REFERENCES DimTiempo(TiempoKey),

    CONSTRAINT FK_FactVentas_DimTransportista 
        FOREIGN KEY (TransportistaKey) REFERENCES DimTransportista(TransportistaKey)
);
GO