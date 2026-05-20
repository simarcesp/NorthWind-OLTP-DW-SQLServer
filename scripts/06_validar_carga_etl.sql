USE NorthWindDW;

SELECT COUNT(*) AS TotalClientes FROM dbo.DimCliente;
SELECT COUNT(*) AS TotalEmpleados FROM dbo.DimEmpleado;
SELECT COUNT(*) AS TotalProductos FROM dbo.DimProducto;
SELECT COUNT(*) AS TotalTransportistas FROM dbo.DimTransportista;
SELECT COUNT(*) AS TotalFechas FROM dbo.DimTiempo;
SELECT COUNT(*) AS TotalVentas FROM dbo.FactVentas;