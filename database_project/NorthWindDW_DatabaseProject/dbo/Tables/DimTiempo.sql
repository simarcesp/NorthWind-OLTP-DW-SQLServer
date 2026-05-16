CREATE TABLE [dbo].[DimTiempo] (
    [TiempoKey] INT           NOT NULL,
    [Fecha]     DATE          NOT NULL,
    [Anio]      INT           NOT NULL,
    [Mes]       INT           NOT NULL,
    [NombreMes] NVARCHAR (20) NULL,
    [Dia]       INT           NOT NULL,
    [Trimestre] INT           NOT NULL,
    PRIMARY KEY CLUSTERED ([TiempoKey] ASC)
);

