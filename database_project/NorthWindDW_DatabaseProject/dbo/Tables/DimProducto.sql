CREATE TABLE [dbo].[DimProducto] (
    [ProductoKey]    INT            IDENTITY (1, 1) NOT NULL,
    [ProductID]      INT            NOT NULL,
    [NombreProducto] NVARCHAR (100) NOT NULL,
    [Categoria]      NVARCHAR (100) NULL,
    [Proveedor]      NVARCHAR (100) NULL,
    [PrecioUnitario] MONEY          NULL,
    [Descontinuado]  BIT            NULL,
    PRIMARY KEY CLUSTERED ([ProductoKey] ASC)
);

