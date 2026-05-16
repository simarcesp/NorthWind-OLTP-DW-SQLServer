USE NorthWindDW;
GO

DELETE FROM FactVentas;
DELETE FROM DimCliente;
DELETE FROM DimEmpleado;
DELETE FROM DimProducto;
DELETE FROM DimTransportista;
DELETE FROM DimTiempo;
GO

DBCC CHECKIDENT ('FactVentas', RESEED, 0);
DBCC CHECKIDENT ('DimCliente', RESEED, 0);
DBCC CHECKIDENT ('DimEmpleado', RESEED, 0);
DBCC CHECKIDENT ('DimProducto', RESEED, 0);
DBCC CHECKIDENT ('DimTransportista', RESEED, 0);
GO

INSERT INTO DimCliente (
    CustomerID,
    NombreCliente,
    Contacto,
    Ciudad,
    Pais
)
SELECT 
    CustomerID,
    CompanyName,
    ContactName,
    City,
    Country
FROM NorthWind.dbo.Customers;
GO

INSERT INTO DimEmpleado (
    EmployeeID,
    NombreEmpleado,
    Cargo,
    Ciudad,
    Pais
)
SELECT 
    EmployeeID,
    FirstName + ' ' + LastName AS NombreEmpleado,
    Title,
    City,
    Country
FROM NorthWind.dbo.Employees;
GO

INSERT INTO DimProducto (
    ProductID,
    NombreProducto,
    Categoria,
    Proveedor,
    PrecioUnitario,
    Descontinuado
)
SELECT 
    p.ProductID,
    p.ProductName,
    c.CategoryName,
    s.CompanyName,
    p.UnitPrice,
    p.Discontinued
FROM NorthWind.dbo.Products p
INNER JOIN NorthWind.dbo.Categories c
    ON p.CategoryID = c.CategoryID
INNER JOIN NorthWind.dbo.Suppliers s
    ON p.SupplierID = s.SupplierID;
GO

INSERT INTO DimTransportista (
    ShipperID,
    NombreTransportista,
    Telefono
)
SELECT 
    ShipperID,
    CompanyName,
    Phone
FROM NorthWind.dbo.Shippers;
GO

INSERT INTO DimTiempo (
    TiempoKey,
    Fecha,
    Anio,
    Mes,
    NombreMes,
    Dia,
    Trimestre
)
SELECT DISTINCT
    CONVERT(INT, FORMAT(OrderDate, 'yyyyMMdd')) AS TiempoKey,
    CAST(OrderDate AS DATE) AS Fecha,
    YEAR(OrderDate) AS Anio,
    MONTH(OrderDate) AS Mes,
    DATENAME(MONTH, OrderDate) AS NombreMes,
    DAY(OrderDate) AS Dia,
    DATEPART(QUARTER, OrderDate) AS Trimestre
FROM NorthWind.dbo.Orders
WHERE OrderDate IS NOT NULL;
GO

INSERT INTO FactVentas (
    ClienteKey,
    EmpleadoKey,
    ProductoKey,
    TiempoKey,
    TransportistaKey,
    OrderID,
    Cantidad,
    PrecioUnitario,
    Descuento,
    VentaBruta,
    MontoDescuento,
    VentaNeta,
    CostoEnvio
)
SELECT
    dc.ClienteKey,
    de.EmpleadoKey,
    dp.ProductoKey,
    dt.TiempoKey,
    dsh.TransportistaKey,
    o.OrderID,
    od.Quantity,
    od.UnitPrice,
    od.Discount,
    od.Quantity * od.UnitPrice AS VentaBruta,
    od.Quantity * od.UnitPrice * od.Discount AS MontoDescuento,
    od.Quantity * od.UnitPrice * (1 - od.Discount) AS VentaNeta,
    o.Freight AS CostoEnvio
FROM NorthWind.dbo.Orders o
INNER JOIN NorthWind.dbo.OrderDetails od
    ON o.OrderID = od.OrderID
INNER JOIN DimCliente dc
    ON o.CustomerID = dc.CustomerID
INNER JOIN DimEmpleado de
    ON o.EmployeeID = de.EmployeeID
INNER JOIN DimProducto dp
    ON od.ProductID = dp.ProductID
INNER JOIN DimTiempo dt
    ON CONVERT(INT, FORMAT(o.OrderDate, 'yyyyMMdd')) = dt.TiempoKey
INNER JOIN DimTransportista dsh
    ON o.ShipVia = dsh.ShipperID;
GO