USE NorthWindDW;
GO

SELECT COUNT(*) AS TotalClientes FROM DimCliente;
SELECT COUNT(*) AS TotalEmpleados FROM DimEmpleado;
SELECT COUNT(*) AS TotalProductos FROM DimProducto;
SELECT COUNT(*) AS TotalTransportistas FROM DimTransportista;
SELECT COUNT(*) AS TotalFechas FROM DimTiempo;
SELECT COUNT(*) AS TotalVentas FROM FactVentas;