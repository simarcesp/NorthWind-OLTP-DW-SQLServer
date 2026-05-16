CREATE TABLE [dbo].[DimCliente] (
    [ClienteKey]    INT            IDENTITY (1, 1) NOT NULL,
    [CustomerID]    NCHAR (5)      NOT NULL,
    [NombreCliente] NVARCHAR (100) NOT NULL,
    [Contacto]      NVARCHAR (100) NULL,
    [Ciudad]        NVARCHAR (50)  NULL,
    [Pais]          NVARCHAR (50)  NULL,
    PRIMARY KEY CLUSTERED ([ClienteKey] ASC)
);

