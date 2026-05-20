\# Diseño OLTP y Data Warehouse - NorthWind SQL Server



\## Descripción del proyecto



Este proyecto implementa un modelo transaccional OLTP y un modelo analítico Data Warehouse utilizando SQL Server, a partir de la base de datos NorthWind proporcionada en clase.



El objetivo principal es analizar las ventas de la empresa NorthWind mediante un modelo dimensional tipo estrella, permitiendo obtener métricas como ventas totales por categoría, ventas por periodo de tiempo y cantidad de registros cargados en el Data Warehouse.



\## Dominio de negocio



El dominio seleccionado es ventas y distribución de productos.



NorthWind representa una empresa comercializadora que administra clientes, empleados, productos, proveedores, categorías, transportistas, pedidos y detalles de pedidos.



\## Alcance del sistema



El sistema permite:



\- Registrar clientes.

\- Registrar productos.

\- Registrar empleados.

\- Registrar pedidos.

\- Registrar detalles de pedidos.

\- Relacionar productos con categorías y proveedores.

\- Relacionar pedidos con clientes, empleados y transportistas.

\- Analizar ventas mediante un Data Warehouse.



\## Modelo OLTP



La base NorthWind funciona como modelo OLTP, ya que está orientada al registro de operaciones transaccionales.



\### Entidades principales



\- Customers

\- Employees

\- Orders

\- OrderDetails

\- Products

\- Categories

\- Suppliers

\- Shippers



\### Relaciones principales



\- Un cliente puede realizar muchos pedidos.

\- Un empleado puede atender muchos pedidos.

\- Un pedido puede tener varios productos.

\- Un producto puede aparecer en varios pedidos.

\- Una categoría puede tener varios productos.

\- Un proveedor puede suministrar varios productos.

\- Un transportista puede enviar varios pedidos.



\### Reglas de negocio básicas



\- Todo pedido debe estar asociado a un cliente.

\- Todo pedido debe ser atendido por un empleado.

\- Un pedido debe tener uno o más productos.

\- Cada producto pertenece a una categoría.

\- Cada producto tiene un proveedor.

\- Un pedido puede tener un transportista asignado.

\- La venta neta se calcula considerando cantidad, precio unitario y descuento.

\- No se debe perder el historial de ventas aunque un producto esté descontinuado.



\## Normalización



El modelo OLTP de NorthWind se encuentra normalizado hasta Tercera Forma Normal.



\### Primera Forma Normal



Las tablas poseen columnas con valores atómicos. Por ejemplo, cada producto se registra como una fila independiente en la tabla Products.



\### Segunda Forma Normal



Los atributos dependen de la clave primaria correspondiente. En el detalle de pedidos, los datos como cantidad, precio unitario y descuento dependen del pedido y del producto vendido.



\### Tercera Forma Normal



Se evita la redundancia innecesaria. Por ejemplo, la categoría no se almacena directamente en el detalle de ventas, sino que se obtiene mediante la relación Products y Categories.



\## Modelo Data Warehouse



Se diseñó un modelo dimensional tipo estrella orientado al análisis de ventas.



\### Tabla de hechos



\- FactVentas



\### Dimensiones



\- DimCliente

\- DimEmpleado

\- DimProducto

\- DimTiempo

\- DimTransportista



\## Métricas implementadas



\- Cantidad vendida

\- Precio unitario

\- Descuento

\- Venta bruta

\- Monto de descuento

\- Venta neta

\- Costo de envío



La métrica principal es:



VentaNeta = Cantidad \* PrecioUnitario \* (1 - Descuento)



\## Estructura del repositorio



```text

NorthWind-OLTP-DW-SQLServer/

│

├── scripts/

│   ├── 01\_crear\_dw.sql

│   ├── 02\_cargar\_dw.sql

│   ├── 03\_validaciones\_dw.sql

│   └── 04\_consultas\_analiticas.sql

│

├── docs/

│   ├── diagrama\_oltp.png

│   └── diagrama\_dw.png

│

├── dacpac/

│

├── database\_project/

│

└── README.md

```



\## Scripts incluidos



\### 01\_crear\_dw.sql



Contiene la creación de la base de datos NorthWindDW y las tablas dimensionales.



\### 02\_cargar\_dw.sql



Contiene la carga de datos desde NorthWind hacia NorthWindDW.



\### 03\_validaciones\_dw.sql



Contiene consultas para validar la cantidad de registros cargados.



Resultados esperados:



\- TotalClientes: 91

\- TotalEmpleados: 9

\- TotalProductos: 77

\- TotalTransportistas: 3

\- TotalFechas: 480

\- TotalVentas: 2155



\### 04\_consultas\_analiticas.sql



Contiene consultas de análisis:



\- Ventas totales por categoría.

\- Ventas totales por año y mes.



\## Instrucciones de despliegue



1\. Instalar SQL Server Developer Edition.

2\. Instalar SQL Server Management Studio.

3\. Restaurar la base de datos NorthWind desde el archivo Northwind.bak.

4\. Crear la base de datos NorthWindDW ejecutando el script 01\_crear\_dw.sql.

5\. Cargar los datos del Data Warehouse ejecutando el script 02\_cargar\_dw.sql.

6\. Validar los datos ejecutando el script 03\_validaciones\_dw.sql.

7\. Ejecutar las consultas analíticas del script 04\_consultas\_analiticas.sql.

8\. Crear el proyecto DACPAC en Visual Studio o SQL Server Data Tools.

9\. Compilar el proyecto y generar el archivo .dacpac.

10\. Subir todos los archivos al repositorio de GitHub.



\## Consultas analíticas implementadas



\### Ventas por categoría



Permite conocer qué categorías generan mayores ingresos.



\### Ventas por año y mes



Permite analizar la evolución de ventas en el tiempo.



\## Herramientas utilizadas



\- SQL Server 2025 Developer Edition

\- SQL Server Management Studio 22

\- SQL Server Data Tools

\- Visual Studio Community

\- GitHub

---

# Segunda parte: Proceso ETL con SSIS

## Descripción

En esta segunda parte del proyecto se diseñó e implementó un proceso ETL utilizando SQL Server Integration Services (SSIS), con el objetivo de cargar información desde la base de datos transaccional OLTP `NorthWind` hacia el Data Warehouse `NorthWindDW`.

El proceso ETL permite extraer datos desde el modelo OLTP, aplicar transformaciones, calcular campos necesarios y cargar la información en las tablas dimensionales y en la tabla de hechos del Data Warehouse.

## Objetivo

Diseñar e implementar procesos ETL para cargar información desde una base de datos OLTP hacia un Data Warehouse, aplicando buenas prácticas de integración, transformación, validación y automatización de datos.

## Herramientas utilizadas

- SQL Server
- SQL Server Management Studio
- Visual Studio
- SQL Server Data Tools
- SQL Server Integration Services
- OLE DB Source
- OLE DB Destination
- Git
- GitHub

## Bases de datos utilizadas

### Base de datos origen

```text
NorthWind
Base de datos destino
NorthWindDW
Tablas origen utilizadas
Tabla origen	Descripción
Customers	Información de clientes
Employees	Información de empleados
Products	Información de productos
Shippers	Información de transportistas
Orders	Información de pedidos
OrderDetails	Detalle de productos vendidos
Tablas destino utilizadas
Tabla destino	Tipo	Descripción
DimCliente	Dimensión	Información de clientes
DimEmpleado	Dimensión	Información de empleados
DimProducto	Dimensión	Información de productos
DimTransportista	Dimensión	Información de transportistas
DimTiempo	Dimensión	Información de fechas
FactVentas	Hechos	Información de ventas
Proyecto SSIS creado

Se creó un proyecto de tipo Integration Services Project en Visual Studio.

Nombre del proyecto:

NorthWind_ETL_SSIS

Paquete principal utilizado:

Package.dtsx

Ubicación dentro del repositorio:

ssis_project/NorthWind_ETL_SSIS/

Archivos principales del proyecto SSIS:

NorthWind_ETL_SSIS.dtproj
NorthWind_ETL_SSIS.sln
Package.dtsx
Project.params
NorthWind_ETL_SSIS.database
Configuración de conexiones

En el proyecto SSIS se configuraron dos administradores de conexión OLE DB.

Conexión al OLTP
localhost.NorthWind

Esta conexión se utilizó para extraer los datos desde la base transaccional.

Conexión al Data Warehouse
localhost.NorthWindDW

Esta conexión se utilizó para cargar los datos transformados en el Data Warehouse.

Flujo general del proceso ETL

El flujo de control fue diseñado de manera secuencial. Primero se cargan las dimensiones y al final la tabla de hechos.

ETL DimCliente
     ↓
ETL DimEmpleado
     ↓
ETL DimProducto
     ↓
ETL DimTransportista
     ↓
ETL DimTiempo
     ↓
ETL FactVentas

Este orden permite mantener la integridad referencial, ya que la tabla FactVentas depende de las claves generadas en las dimensiones.

Tareas ETL implementadas
ETL DimCliente

La tarea ETL DimCliente carga la dimensión de clientes desde NorthWind hacia NorthWindDW.dbo.DimCliente.

Columnas principales:

CustomerID
NombreCliente
Contacto
Ciudad
Pais

La columna ClienteKey se omite porque es una clave automática generada por el Data Warehouse.

ETL DimEmpleado

Consulta utilizada:

SELECT
    EmployeeID,
    FirstName + ' ' + LastName AS NombreEmpleado,
    Title AS Cargo,
    City AS Ciudad,
    Country AS Pais
FROM Employees;

Asignaciones principales:

EmployeeID      → EmployeeID
NombreEmpleado  → NombreEmpleado
Cargo           → Cargo
Ciudad          → Ciudad
Pais            → Pais

La columna EmpleadoKey se omite porque se genera automáticamente.

ETL DimProducto

Consulta utilizada:

SELECT
    ProductID,
    ProductName AS NombreProducto,
    CategoryID AS Categoria,
    SupplierID AS Proveedor,
    UnitPrice AS PrecioUnitario,
    Discontinued AS Descontinuado
FROM Products;

Asignaciones principales:

ProductID       → ProductID
NombreProducto  → NombreProducto
Categoria       → Categoria
Proveedor       → Proveedor
PrecioUnitario  → PrecioUnitario
Descontinuado   → Descontinuado

La columna ProductoKey se omite porque se genera automáticamente.

ETL DimTransportista

Consulta utilizada:

SELECT
    ShipperID,
    CompanyName AS NombreTransportista,
    Phone AS Telefono
FROM Shippers;

Asignaciones principales:

ShipperID             → ShipperID
NombreTransportista   → NombreTransportista
Telefono              → Telefono

La columna TransportistaKey se omite porque se genera automáticamente.

ETL DimTiempo

Consulta utilizada:

SELECT DISTINCT
    CONVERT(INT, FORMAT(OrderDate, 'yyyyMMdd')) AS TiempoKey,
    CAST(OrderDate AS DATE) AS Fecha,
    YEAR(OrderDate) AS Anio,
    MONTH(OrderDate) AS Mes,
    DATENAME(MONTH, OrderDate) AS NombreMes,
    DAY(OrderDate) AS Dia,
    DATEPART(QUARTER, OrderDate) AS Trimestre
FROM Orders
WHERE OrderDate IS NOT NULL;

Asignaciones principales:

TiempoKey  → TiempoKey
Fecha      → Fecha
Anio       → Anio
Mes        → Mes
NombreMes  → NombreMes
Dia        → Dia
Trimestre  → Trimestre

En esta dimensión no se omite TiempoKey, ya que se calcula directamente a partir de la fecha con el formato yyyyMMdd.

ETL FactVentas

La tarea ETL FactVentas carga la tabla de hechos de ventas. Para esta carga se relacionan los pedidos y detalles de pedidos con las dimensiones previamente cargadas.

Consulta utilizada:

SELECT
    dc.ClienteKey,
    de.EmpleadoKey,
    dp.ProductoKey,
    dt.TransportistaKey,
    CONVERT(INT, CONVERT(VARCHAR(8), o.OrderDate, 112)) AS TiempoKey,
    od.OrderID,
    CONVERT(INT, od.Quantity) AS Cantidad,
    CONVERT(DECIMAL(18,2), od.UnitPrice) AS PrecioUnitario,
    CONVERT(DECIMAL(18,4), od.Discount) AS Descuento,
    CONVERT(DECIMAL(18,2), od.Quantity * od.UnitPrice) AS VentaBruta,
    CONVERT(DECIMAL(18,2), od.Quantity * od.UnitPrice * od.Discount) AS MontoDescuento,
    CONVERT(DECIMAL(18,2), od.Quantity * od.UnitPrice * (1 - od.Discount)) AS VentaNeta,
    CONVERT(DECIMAL(18,2), o.Freight) AS CostoEnvio
FROM NorthWind.dbo.OrderDetails od
INNER JOIN NorthWind.dbo.Orders o 
    ON od.OrderID = o.OrderID
INNER JOIN NorthWindDW.dbo.DimCliente dc
    ON o.CustomerID = dc.CustomerID
INNER JOIN NorthWindDW.dbo.DimEmpleado de
    ON o.EmployeeID = de.EmployeeID
INNER JOIN NorthWindDW.dbo.DimProducto dp
    ON od.ProductID = dp.ProductID
INNER JOIN NorthWindDW.dbo.DimTransportista dt
    ON o.ShipVia = dt.ShipperID
WHERE o.OrderDate IS NOT NULL;

Asignaciones principales:

ClienteKey        → ClienteKey
<omitir>          → VentaKey
EmpleadoKey       → EmpleadoKey
ProductoKey       → ProductoKey
TiempoKey         → TiempoKey
TransportistaKey  → TransportistaKey
OrderID           → OrderID
Cantidad          → Cantidad
PrecioUnitario    → PrecioUnitario
Descuento         → Descuento
VentaBruta        → VentaBruta
MontoDescuento    → MontoDescuento
VentaNeta         → VentaNeta
CostoEnvio        → CostoEnvio

La columna VentaKey se omite porque corresponde a una clave automática.

Transformaciones aplicadas

Durante el proceso ETL se aplicaron las siguientes transformaciones:

Transformación	Descripción
Renombrado de columnas	Se cambiaron nombres técnicos por nombres más descriptivos
Concatenación	Se unió nombre y apellido de empleados
Conversión de fechas	Se generó TiempoKey con formato yyyyMMdd
Conversión de tipos de datos	Se convirtieron cantidades y montos a tipos numéricos adecuados
Cálculo de venta bruta	Se calculó el total antes del descuento
Cálculo del descuento	Se calculó el monto descontado
Cálculo de venta neta	Se calculó el total final después del descuento
Obtención de claves dimensionales	Se relacionó la tabla de hechos con las dimensiones
Campos calculados
VentaBruta = Cantidad * PrecioUnitario
MontoDescuento = Cantidad * PrecioUnitario * Descuento
VentaNeta = Cantidad * PrecioUnitario * (1 - Descuento)
CostoEnvio = Freight
TiempoKey = Fecha en formato yyyyMMdd
Validaciones aplicadas

Se realizaron las siguientes validaciones:

Verificación de conexión a la base NorthWind.
Verificación de conexión a la base NorthWindDW.
Vista previa de datos en cada OLE DB Source.
Revisión de asignaciones en cada OLE DB Destination.
Ejecución individual de cada tarea.
Ejecución completa del paquete.
Comparación de conteos entre las tablas del Data Warehouse.
Verificación de integridad en la carga de la tabla de hechos.
Limpieza previa del Data Warehouse

Antes de ejecutar el paquete completo, se limpian las tablas del Data Warehouse para evitar duplicidad de datos.

Script utilizado:

USE NorthWindDW;

DELETE FROM dbo.FactVentas;

DELETE FROM dbo.DimTiempo;
DELETE FROM dbo.DimTransportista;
DELETE FROM dbo.DimProducto;
DELETE FROM dbo.DimEmpleado;
DELETE FROM dbo.DimCliente;

Este script se encuentra en:

scripts/05_limpiar_dw_para_etl.sql
Validación de carga final

Después de ejecutar el paquete completo, se validaron los registros cargados con el siguiente script:

USE NorthWindDW;

SELECT COUNT(*) AS TotalClientes FROM dbo.DimCliente;
SELECT COUNT(*) AS TotalEmpleados FROM dbo.DimEmpleado;
SELECT COUNT(*) AS TotalProductos FROM dbo.DimProducto;
SELECT COUNT(*) AS TotalTransportistas FROM dbo.DimTransportista;
SELECT COUNT(*) AS TotalFechas FROM dbo.DimTiempo;
SELECT COUNT(*) AS TotalVentas FROM dbo.FactVentas;

Este script se encuentra en:

scripts/06_validar_carga_etl.sql

Resultados obtenidos:

Tabla	Registros cargados
DimCliente	91
DimEmpleado	9
DimProducto	77
DimTransportista	3
DimTiempo	480
FactVentas	2155
Manejo de errores

Durante el desarrollo se identificaron y corrigieron los siguientes errores:

Error de proveedor OLE DB

Se presentó un error con el proveedor SQLNCLI11, debido a que no estaba registrado en el equipo.

Solución:

Se seleccionó Microsoft OLE DB Driver for SQL Server.
Error por duplicidad de datos

Al ejecutar varias veces las tareas ETL, se intentaban insertar datos duplicados en las tablas del Data Warehouse.

Solución:

Se agregó un script de limpieza previo a la ejecución del paquete completo.
Error por nombre de tabla

Inicialmente se intentó usar la tabla Order Details, pero en la base utilizada el nombre correcto era:

OrderDetails

Para verificarlo se utilizó:

SELECT 
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME LIKE '%Order%';
Evidencias de ejecución

Las evidencias del proceso ETL se encuentran en la carpeta:

evidencias/

Archivos incluidos:

01_flujo_etl_completo.png
02_ejecucion_exitosa.png
03_validacion_conteos.png
Evidencia	Descripción
01_flujo_etl_completo.png	Flujo ETL diseñado y conectado en Visual Studio
02_ejecucion_exitosa.png	Ejecución correcta del paquete SSIS
03_validacion_conteos.png	Validación de registros cargados en SQL Server
Scripts agregados para el proceso ETL

Además de los scripts del diseño del Data Warehouse, se agregaron scripts de apoyo para el proceso ETL.

scripts/
├── 05_limpiar_dw_para_etl.sql
└── 06_validar_carga_etl.sql
05_limpiar_dw_para_etl.sql

Este script limpia las tablas del Data Warehouse antes de ejecutar el paquete SSIS.

06_validar_carga_etl.sql

Este script valida la cantidad de registros cargados en cada tabla del Data Warehouse.

Estructura actualizada del repositorio
NorthWind-OLTP-DW-SQLServer/
│
├── dacpac/
├── database_project/
├── docs/
├── evidencias/
│   ├── 01_flujo_etl_completo.png
│   ├── 02_ejecucion_exitosa.png
│   └── 03_validacion_conteos.png
│
├── scripts/
│   ├── 01_crear_dw.sql
│   ├── 02_cargar_dw.sql
│   ├── 03_validaciones_dw.sql
│   ├── 04_consultas_analiticas.sql
│   ├── 05_limpiar_dw_para_etl.sql
│   └── 06_validar_carga_etl.sql
│
├── ssis_project/
│   └── NorthWind_ETL_SSIS/
│       ├── NorthWind_ETL_SSIS.database
│       ├── NorthWind_ETL_SSIS.dtproj
│       ├── NorthWind_ETL_SSIS.sln
│       ├── Package.dtsx
│       └── Project.params
│
├── .gitignore
└── README.md
Instrucciones para ejecutar el ETL
Abrir SQL Server Management Studio.
Verificar que existan las bases de datos NorthWind y NorthWindDW.
Ejecutar el script de limpieza:
scripts/05_limpiar_dw_para_etl.sql
Abrir el proyecto SSIS en Visual Studio:
ssis_project/NorthWind_ETL_SSIS/NorthWind_ETL_SSIS.sln
Verificar las conexiones OLE DB:
localhost.NorthWind
localhost.NorthWindDW
Abrir el paquete:
Package.dtsx
Ejecutar el paquete completo desde Visual Studio.
Verificar que todas las tareas terminen con check verde.
Ejecutar el script de validación:
scripts/06_validar_carga_etl.sql
Revisar los conteos finales en SQL Server.
Resultado final del ETL

El proceso ETL fue ejecutado correctamente.

Resultados finales:

DimCliente: 91 registros
DimEmpleado: 9 registros
DimProducto: 77 registros
DimTransportista: 3 registros
DimTiempo: 480 registros
FactVentas: 2155 registros

El paquete SSIS finalizó correctamente y los datos fueron cargados en el Data Warehouse.

Publicación en GitHub

Para subir el proyecto actualizado a GitHub se utilizan los siguientes comandos:

git status
git add .
git commit -m "Agregar proceso ETL con SSIS"
git push
Conclusión de la segunda parte

Se implementó correctamente un proceso ETL utilizando SQL Server Integration Services para cargar información desde la base OLTP NorthWind hacia el Data Warehouse NorthWindDW.

El proceso permitió cargar las dimensiones de clientes, empleados, productos, transportistas y tiempo. Posteriormente se cargó la tabla de hechos FactVentas, utilizando las claves dimensionales correspondientes.

La ejecución completa del paquete terminó correctamente y la validación mediante consultas SQL confirmó que los datos fueron cargados de forma consistente. Con esto, el Data Warehouse quedó listo para realizar consultas analíticas sobre las ventas.


\## Autor

Simar Cespedes Galvez

