

USE comercial_db;
GO

-- Utilizando el oprerador asterisco (*), no es muy recomendable
-- *, todas las columnas

SELECT *
FROM productos;

-- Seleccionar columnas necesarias  (Proyeccion)

SELECT 
  nombre
FROM estados; --Lista de seleccion todos los campos que se quiere ver 
GO

-- 

SELECT 
  codigo,
  nombre,
  precio
FROM productos;
GO

SELECT 
	nombre, apellido_paterno telefono, correo
FROM clientes;
GO


-- Alias de Columna
-- Es un nombre temporal asignado a una colmna dentro del
-- resultadode una consulta


SELECT 
	codigo,
	nombre,
	precio
FROM productos;
--
SELECT 
	codigo AS codigo_producto,
	nombre AS nombre_producto,
	precio AS precio_unitario
FROM productos;
GO
--
SELECT 
	codigo AS [codigo producto],
	nombre AS [nombre producto],
	precio AS [precio unitario]
FROM productos;
GO
--
SELECT 
	codigo AS 'codigo producto',
	nombre AS 'nombre producto',
	precio AS 'precio unitario'
FROM productos;
GO
-- Otra forma de poner alias (No recomendada)
SELECT 
	codigo  codigo_producto,
	nombre  nombre_producto,
	precio  precio_unitario
FROM productos;
GO
-- Alias Tablas
SELECT
	p.codigo,
	p.nombre,
	p.precio
FROM productos AS p;



SELECT
	productos.codigo,
	productos.nombre,
	productos.precio
FROM productos ;
GO

SELECT
	productos.codigo,
	productos.nombre,
	productos.precio
FROM productos AS p;
GO

SELECT 
	categorias.id_categoria AS [numero_categoria],
	categorias.nombre AS [nombre_categoria],
	id_producto AS [numero_producto],
	productos.nombre AS nombre_producto,
	precio,
	existencia
FROM categorias
INNER JOIN
productos
ON categorias.id_categoria = productos.id_categoria;

SELECT 
	c.id_categoria AS [numero_categoria],
	c.nombre AS [nombre_categoria],
	p.id_producto AS [numero_producto],
	p.nombre AS nombre_producto,
	p.precio,
	p.existencia
FROM categorias AS c
INNER JOIN
productos AS p
ON c.id_categoria = p.id_categoria;


-- Columnas calculada
-- Seleccionar los datos de los productos y el valor del inventario


/*
	() 
	*,/
	%
	+,-

*/
SELECT
	p.codigo AS #,
	p.nombre AS [nombre_producto],
	p.precio AS [precio_producto],
	p.existencia AS [existencia_producto],
	(precio * existencia)  AS valor_inventario
	
FROM productos AS p;

-- Seleccionar datos de las ventas , numero de ventas cantidad vendida
-- precio, descuento y calcular el importe bruto, importe con descuento y reporte neto
-- (importebruto por descuento entre 100) y
-- el importe neto (importe bruto por 1 menos el descuento entre 100)

SELECT
dv.id_venta AS [#venta],
dv.cantidad AS [cantidad_vendida],
dv.precio AS [precio_venta],
dv.descuento AS [descuento],
(dv.cantidad * dv.precio) AS [importe_bruto],
(dv.cantidad * dv.precio * descuento/100) AS importe_descuento,
dv.cantidad * dv.precio *  (1- descuento /100.0) AS importe_neto

FROM detalle_ventas AS dv;


-- USO DE DISTINCT

-- Elimina del resultado las filas  que tengan valores repetidos en tod
-- las columnas seleccionadas

/*================================================================
	SELECT DISTINCT columna
	FROM tabla;

================================================================*/

-- Ejemplo sin distinct
-- Selecciona los sexos de los clientes

SELECT sexo
FROM clientes;

-- Ejemplo con DISTINCT

SELECT DISTINCT
   sexo
FROM clientes;

-- Seleccionar los distintos descuentos que se ha aplicado a las ventas

SELECT
	dv.descuento
	FROM detalle_ventas AS dv;


	-- Seleccionar los distintos departamentos a los que pertenecen los empleados


	SELECT DISTINCT
	e.id_departamento AS [departamento]

	FROM empleados AS e;

	-- DISTINCT para varias columnas 
	-- Cuando se utiliza con varias columnas, se evalua la combinaciom completa

	SELECT DISTINCT 
	p.id_proveedor,
	p.id_proveedor

	FROM productos AS p;
	GO
	
	-- Uso de TOP
	-- Limita la cantidad de filas devueltas por un a consulta

	/*================================================================================
	 SELECT TOP (cantidad)
	 columna_1,
	 columna_2,
	 columna_n
	 FROM tabla;
	====================================================================================*/

	-- seleccionar cinco primeros productos encontrados en la tabla productos

	SELECT  (15)
	id_producto,
	codigo
	FROM productos AS p
	
	-- Seleccionar los primeros 5 productos que aparescan en la consulta mostrando 
	-- el codigo, nombre, precio, existencia y el valor del inventario
	-- de la tabla productos

	SELECT
	p.codigo,
	p.nombre,
	p.precio,
	p.existencia,
	(p.precio * p.existencia) AS valor_inventario
	FROM productos AS p;

	

	-- TOP CON PORCENTAJE
	-- SQL Server permite limitar el resultado mediante un porcentaje 

	/*
	  SELECT TOP (porcentaje) PERCENT
		columnas
		FROM tabla;
	*/

	-- Seleccionar el 10 por ciento de los registros de la tabla productos
	-- mostrando numero de productos, codigo y nombre

	SELECT TOP (10) PERCENT
		p.id_producto,
		p.codigo,
		p.nombre
	 FROM productos AS p;
	 GO

	 -- Seleccionar los tres primeros descuentos distintos

	 SELECT  DISTINCT TOP(3)
		descuento
	 FROM detalle_ventas AS dv;

