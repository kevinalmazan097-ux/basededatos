# Construccion de Base de Datos con Lenguaje SQL

El leguaje SQL (Structure query Language), se divide en cinco grandes categorias:

1. DDL (Data Definition Language)
2. DML (Data Manmipulation Language)
3. DQL (Data Query Language)
4. DCL (Data Constrol Language - Controla Permisos) - GRANT, REVOKE
5. TCL (Transaction Constrol Language - Controla Transacciones ) - BEGIN, TRANSACTION, COMMIT,
ROLLBACK, SAVEPOINT


## SQL-DDL 

**Leguaje de Definicion de Datos**

se utiliza para **crear y modificar la estructura** de una base de datos

Con DDL trabajamos sobres los objetos de la base de datos:

- _Base de datos_
- _Tablas_
- _Restricciones_
- Vistas
- Indices
- Esquemas
- Store Procedures
- Functions
- Triggers



| Comado| Funcion |
| :--- | :--- |
|CREATE | Crea objetos de la base de datos |
|ALTER | Modifica objetos de la base de datos  |
| DROP | Elimina objetos de la base de datos  |
|TRUNCATE | Vacia una tabla  |
|RENAME | Renombrar Objetos (Segun el SGBD) |

## SQL-DML

**Lenguaje de manipulacion de datos**

Sirve para **Trabajar con la informacion almacenada**
 con este lenguaje no se cambia la estructura, sino los registros

 **Comandos Principales**
| Comado| Funcion |
| :--- | :--- |
 |INSERT | Inserta Registros |
 |UPDATE| Actualiza Registro |
  |DELETE | Elimina Registro |

  ## SQL-DQL

  **Lenguaje de consulta de datos**

  su funcion es **Consultar informacion**

  Este es probablemente el grupo mas utilizado

 **Comandos Principales**
| Comado| Funcion |
| :--- | :--- |
 |SELECT | Consultar Informacion |

 Generalmente se combina con:

 - WHERE
 - ORDER BY
 - GROUP BY
 - HAVING
 - JOIN (LEFT, INNER, FULL, CROSS)
 - DISTINCT
 - TOP/LIMIT
 - Funciones de Agregado (SUM, AVG, MIN, MAX, COUNT)
 - Window Functions (Funciones de ventana).

 ## Nomenclatura para la construccion de las Bases de Datos (Snake case)

La nomenclatura o convencion que mas se recomienda hoy si se busca una nomenclatura moderna, 
portable y alineada con buenas practicas en distintos motores de base de datos

La razon es que funciona de forma consistente en **SQL SERVER, MYSQL o MARIADB** y especialmente 
en **POSTGRESQL**, donde los identificadores sin comillas se convierten automatiamnete 
a minusculas. Con **snake_case** evitas problemas de mayusculas y haces que las consultas sean mas 
legibles.

| Objeto | Convencion | Ejemplo |
|-----------|-----------|-----------|
| Base de Datos    |  snake_case       | Control_escolar          |
|    Esquema       |     snake_case      |     ventas, rh, seguridad      |
|     Tabla      |    Singular en snake_case       |  cliente, pedido, detalle_pedido         |
| Columna |   snake_case     | cliente_id, fecha_registro, correo_electromico        |
|     Pk      |   <tabla>_id        | cliente_id, producto_id         | 
|     FK     |   igual que la PK referenciada       | cliente_id, categoria_id   |
|     Tabla Puente     |   <tabla1>_<tabla2>        | alumno_curso, producto_proveedor  | 


## Nombrar las Restricciones

- pk_cliente
- fk_pedido_cliente
- uq_cliente_corre_electronico
- ck_producto_precio
- df_cliente_activo
- ix_pedido_fecha

**Prefijos**

- pk (Primary Key)
- fk (Foreign Key)
- uq (Unique)
- ck (check)
- df (defaul)
- ix (index)

## ALTER TABLE

permite modificar una tabla existente

puede:

- agregar columnas
- Eliminar columnas
- Modificar columnas
- Agregar restricciones
- Eliminar restricciones




 
