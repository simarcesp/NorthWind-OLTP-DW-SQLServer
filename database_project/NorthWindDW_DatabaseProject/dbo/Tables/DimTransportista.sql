CREATE TABLE [dbo].[DimTransportista] (
    [TransportistaKey]    INT            IDENTITY (1, 1) NOT NULL,
    [ShipperID]           INT            NOT NULL,
    [NombreTransportista] NVARCHAR (100) NOT NULL,
    [Telefono]            NVARCHAR (50)  NULL,
    PRIMARY KEY CLUSTERED ([TransportistaKey] ASC)
);

