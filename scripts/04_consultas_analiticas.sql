USE NorthWindDW;
GO

-- Ventas totales por categoría
SELECT 
    dp.Categoria,
    SUM(fv.VentaNeta) AS TotalVentas
FROM FactVentas fv
INNER JOIN DimProducto dp
    ON fv.ProductoKey = dp.ProductoKey
GROUP BY dp.Categoria
ORDER BY TotalVentas DESC;
GO

-- Ventas totales por año y mes
SELECT 
    dt.Anio,
    dt.Mes,
    SUM(fv.VentaNeta) AS TotalVentas
FROM FactVentas fv
INNER JOIN DimTiempo dt
    ON fv.TiempoKey = dt.TiempoKey
GROUP BY dt.Anio, dt.Mes
ORDER BY dt.Anio, dt.Mes;
GO