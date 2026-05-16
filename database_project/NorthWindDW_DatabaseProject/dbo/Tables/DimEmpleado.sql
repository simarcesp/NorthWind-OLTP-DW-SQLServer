CREATE TABLE [dbo].[DimEmpleado] (
    [EmpleadoKey]    INT            IDENTITY (1, 1) NOT NULL,
    [EmployeeID]     INT            NOT NULL,
    [NombreEmpleado] NVARCHAR (100) NOT NULL,
    [Cargo]          NVARCHAR (100) NULL,
    [Ciudad]         NVARCHAR (50)  NULL,
    [Pais]           NVARCHAR (50)  NULL,
    PRIMARY KEY CLUSTERED ([EmpleadoKey] ASC)
);

