CREATE TABLE [dbo].[FactVentas] (
    [VentaKey]         INT        IDENTITY (1, 1) NOT NULL,
    [ClienteKey]       INT        NOT NULL,
    [EmpleadoKey]      INT        NOT NULL,
    [ProductoKey]      INT        NOT NULL,
    [TiempoKey]        INT        NOT NULL,
    [TransportistaKey] INT        NOT NULL,
    [OrderID]          INT        NOT NULL,
    [Cantidad]         INT        NOT NULL,
    [PrecioUnitario]   MONEY      NOT NULL,
    [Descuento]        FLOAT (53) NOT NULL,
    [VentaBruta]       MONEY      NOT NULL,
    [MontoDescuento]   MONEY      NOT NULL,
    [VentaNeta]        MONEY      NOT NULL,
    [CostoEnvio]       MONEY      NULL,
    PRIMARY KEY CLUSTERED ([VentaKey] ASC),
    CONSTRAINT [FK_FactVentas_DimCliente] FOREIGN KEY ([ClienteKey]) REFERENCES [dbo].[DimCliente] ([ClienteKey]),
    CONSTRAINT [FK_FactVentas_DimEmpleado] FOREIGN KEY ([EmpleadoKey]) REFERENCES [dbo].[DimEmpleado] ([EmpleadoKey]),
    CONSTRAINT [FK_FactVentas_DimProducto] FOREIGN KEY ([ProductoKey]) REFERENCES [dbo].[DimProducto] ([ProductoKey]),
    CONSTRAINT [FK_FactVentas_DimTiempo] FOREIGN KEY ([TiempoKey]) REFERENCES [dbo].[DimTiempo] ([TiempoKey]),
    CONSTRAINT [FK_FactVentas_DimTransportista] FOREIGN KEY ([TransportistaKey]) REFERENCES [dbo].[DimTransportista] ([TransportistaKey])
);

