/*========================================================

SQL-DQL EN SQL SERVER

ARCHIVO:01-CREATE-DATABASE.SQL

DESCRIPCION :CREA LA BASE DE DATOS PARA EL LENGUAJE SQL

=========================================================*/
SELECT COUNT(*) FROM [dbo].[categorias];
SELECT COUNT(*) FROM [dbo].[ciudades] ;
SELECT COUNT(*) FROM [dbo].[clientes];
SELECT COUNT(*) FROM [dbo].[departamentos];
SELECT COUNT(*) FROM [dbo].[detalle_ventas];
SELECT COUNT(*) FROM [dbo].[empleados];
SELECT COUNT(*) FROM [dbo].[estados];
SELECT COUNT(*) FROM [dbo].[productos];
SELECT COUNT(*) FROM [dbo].[proveedores];
SELECT COUNT(*) FROM [dbo].[ventas];
/*===================================================================
-- instruccion SELECT, es la instruccion mas utilizada  en
SQL. Su objetivo es consultar informacion de una o 
varias tablas 

Sintaxis 

SELECT 
	columna_1,
	columna_2,
	columna_3,
	columna_n

====================================================================*/

-- Mostrar todos los estados

SELECT *
FROM estados; -- no es recomendable usarla cuando ay muchos datos 

SELECT 
nombre 
FROM estados;
GO
-- Mostrar los nombres de los departamentos 
SELECT nombre
FROM departamentos;
GO
-- Mostrar el nombre del provedor, el telefono y su contacto
SELECT empresa, 
	telefono , -- proyeccion 
	contacto
FROM proveedores;
GO

-- Alias de columnas 

--Mostra los nombres de los estados 

SELECT nombre 'Nombre del Estado '
FROM estados;
GO

SELECT nombre AS 'Nombre del Estado '
FROM estados;
GO

SELECT nombre NombredelEstado 
FROM estados;
GO

SELECT nombre AS Nombre_del_Estado
FROM estados;
GO


SELECT nombre [Nombre del Estado]
FROM estados;
GO

SELECT COUNT(*) AS [total de Ventas Detalle]
FROM detalle_ventas;
GO

-- Mostrar el codigo, nombre y precio pero con nombres mas adecuados paraq el usuario
-- nombres mas adecuados para el s

SELECT 
	codigo AS codigo_producto,
	(nombre) AS producto,
	precio AS precio_unitario
FROM productos;

-- Orden logico de una consulta SELECT

-- Orden de como escribimos la consulta
-- SELECT
-- FROM
-- WHERE
-- GROUP BY
-- HAVING
-- ORDER BY

-- ORDEN DE EJECUCION DE SQL SERVER

--FROM
--WHERE
--GROUP BY 
--HAVING
--SELECT
--ORDER BY 

