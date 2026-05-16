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



\## Autor



Simar Cespedes Galvez

