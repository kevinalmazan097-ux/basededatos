-- Construccion de Bases de datos con AQL-LDD (Create, Alter, Drop)

-- Crear una base de datos
CREATE DATABASE universidad;
GO 

-- Usar la base de datos
USE universidad;
GO

-- Crear una tabla

CREATE TABLE alumno (
	alumno_id INT,
	nombre VARCHAR (50),
	apellido_paterno VARCHAR (20),
	apellido_materno VARCHAR (20),
	fecha_nacimiento DATE,
	correo VARCHAR (50)

);
GO 

INSERT INTO alumno
VALUES(1, 'Arcadia' , 'Vaca', 'Del corral', '1986-04-07', 'Correo@correo.com');

INSERT INTO alumno
VALUES(1, 'Kevin' , 'Cabeza', 'De Borrego', '1942-05-10', 'Correo@correo.com');

SELECT *
FROM alumno

--	Restricciones
/*
 Las restricciones son reglas que garantizan la integridad de los datos

 Las mas utilizadas son:
 
 - PRIMARY KEY
 - FOREIGN KEY
 - NOT NULL
 - UNIQUE
 - CHECK
 - DEFAULT
*/



DROP TABLE alumno;
GO

-- PRYMARY KEY 
CREATE TABLE alumno(
alumni_id INT PRIMARY KEY,
nombre VARCHAR (50),
correo VARCHAR (50)
);
GO

	INSERT INTO alumno
	VALUES(1, 'Luis', 'correo@luis.com');

	
	INSERT INTO alumno
	VALUES(2, 'Luis', 'correo@luis.com');

	DROP TABLE alumno;
	GO

	CREATE TABLE alumno(
alumno_id INT NOT NULL,
nombre VARCHAR (50),
correo VARCHAR (50)
CONSTRAINT pk_alumno
PRIMARY KEY (alumno_id)
);
GO

INSERT INTO alumno
	VALUES(1, 'Luis', 'correo@luis.com');

	
	INSERT INTO alumno
	VALUES(2, 'Luis', 'correo@luis.com');


	DROP TABLE alumno;

	-- PRIMARY KEY CON IDENTITY

	CREATE TABLE alumno(
alumno_id INT IDENTITY(1,1) PRIMARY KEY,
nombre VARCHAR (50),
correo VARCHAR (50)
);
GO

INSERT INTO alumno
	VALUES( 'Luis', 'correo@luis.com');

	
	INSERT INTO alumno
	VALUES('Luis', 'correo@luis.com');

	SELECT * FROM alumno;

	DROP TABLE alumno;

	CREATE TABLE alumno(
alumno_id INT NOT NULL IDENTITY(1,1) ,
nombre VARCHAR (50),
correo VARCHAR (50)
CONSTRAINT pk_alumno
PRIMARY KEY (alumno_id)
);
GO

-- NOT NULL

CREATE TABLE profesor(

profesor_id INT NOT NULL IDENTITY (1,1),
numero_nomina VARCHAR (20) NOT NULL,
nombre VARCHAR (15) NOT NULL,
apellido_paterno VARCHAR (20) NOT NULL,
apellido_materno VARCHAR (20) NULL,
fecha_ingreso DATE,
CONSTRAINT pk_profesor
PRIMARY KEY (profesor_id)
);
GO

INSERT INTO profesor
VALUES ('23456543234','Luis','Hernandez',NULL, '2027-05-07')

SELECT*
FROM profesor;
  
  INSERT INTO profesor (numero_nomina, nombre, apellido_materno)
  VALUES ('sffreds34', 'Kevin', 'Sonrics')
  -- 
CREATE TABLE categoria(
	categoria_id INT NOT NULL IDENTITY(1, 1),
	nombre VARCHAR(20) NOT NULL UNIQUE,
	activo BIT NOT NULL
);
GO

INSERT INTO categoria VALUES (UPPER('carnes frías'), 1);
INSERT INTO categoria VALUES (UPPER('carnes frías'), 1);

DROP TABLE categoria;

CREATE TABLE categoria(
	categoria_id INT NOT NULL IDENTITY(1, 1),
	CONSTRAINT pk_categoria PRIMARY KEY (categoria_id),
	nombre VARCHAR(20) NOT NULL	CONSTRAINT uq_categoria_nombre UNIQUE,
	activo BIT NOT NULL
);
GO

DROP TABLE categoria;

CREATE TABLE categoria(
	categoria_id INT NOT NULL IDENTITY(1, 1),
	nombre VARCHAR(20) NOT NULL,
	activo BIT NOT NULL,
	CONSTRAINT pk_categoria PRIMARY KEY (categoria_id),
	CONSTRAINT uq_categoria_nombre UNIQUE (nombre)
);
GO

-- RESTRICCIÓN DEFAULT
CREATE TABLE categoria(
	categoria_id INT NOT NULL IDENTITY(1, 1),
	nombre VARCHAR(20) NOT NULL,
	activo BIT NOT NULL DEFAULT 1,
	CONSTRAINT pk_categoria PRIMARY KEY (categoria_id),
	CONSTRAINT uq_categoria_nombre UNIQUE (nombre)
);
GO

INSERT INTO categoria(nombre, activo) VALUES ('Carnes frías', DEFAULT);
INSERT INTO categoria(nombre) VALUES ('Lacteos');

SELECT * FROM categoria;

CREATE DATABASE express_patito;
GO

USE express_patito;
GO

-- Primera forma de construcción (no utilizar en el futuro)
CREATE TABLE producto(
	producto_id INT NOT NULL IDENTITY(1, 1),
	nombre VARCHAR(20) NOT NULL UNIQUE,
	descripcion VARCHAR(80),
	precio DECIMAL(10, 2) NOT NULL CHECK (precio > 0.0),
	existencia INT NOT NULL CHECK(existencia > 0 AND existencia <= 100),
	activo BIT NOT NULL DEFAULT 1,
	tipo CHAR(1) NOT NULL CHECK(tipo = 'r' OR tipo = 'p')
);
GO

INSERT INTO producto VALUES ('pitufo', 'corrientona', 12.50, 30, DEFAULT, 'p');
INSERT INTO producto VALUES ('Quesadita', 'sabrosona', 12.50, 34, DEFAULT, 'r');
INSERT INTO producto(nombre, precio, existencia, tipo) VALUES ('Pantera rosa', 89.9, 56, 'p');

DROP TABLE producto;

-- Segunda forma de construcción (Restricción por columna)
CREATE TABLE producto(
	producto_id INT NOT NULL IDENTITY(1, 1) CONSTRAINT pk_producto PRIMARY KEY,
	nombre VARCHAR(20) NOT NULL CONSTRAINT uq_producto_nombre UNIQUE,
	descripcion VARCHAR(80),
	precio DECIMAL(10, 2) NOT NULL CONSTRAINT ck_producto_precio CHECK (precio > 0.0),
	existencia INT NOT NULL CONSTRAINT ck_producto_existencia CHECK(existencia BETWEEN 1 AND 100),
	activo BIT NOT NULL CONSTRAINT df_producto_activo DEFAULT 1,
	tipo CHAR(1) NOT NULL CONSTRAINT ck_producto_tipo CHECK(tipo IN ('r', 'p'))
);
GO
DROP TABLE producto

-- Tercer forma de construccion (definición al final)
CREATE TABLE producto(
	producto_id INT NOT NULL IDENTITY(1, 1),
	nombre VARCHAR(20) NOT NULL,
	descripcion VARCHAR(80),
	precio DECIMAL(10, 2) NOT NULL,
	existencia INT NOT NULL,
	activo BIT NOT NULL CONSTRAINT df_producto_activo DEFAULT 1,
	tipo CHAR(1) NOT NULL,
	CONSTRAINT pk_producto PRIMARY KEY (producto_id),
	CONSTRAINT uq_producto_nombre UNIQUE (nombre),
	CONSTRAINT ck_producto_precio CHECK (precio > 0.0),
	CONSTRAINT ck_producto_existencia CHECK (existencia BETWEEN 1 AND 100),


);
GO


--Restriccion Foreign key (Integridad Referencial)

CREATE TABLE proveedor(
     proveedor_id INT NOT NULL IDENTITY (1,1),
	 empresa VARCHAR(20) NOT NULL,
	 limite_credito NUMERIC(10,2) NOT NULL,
	 activo BIT NOT NULL
	 CONSTRAINT df_proveedor_activo
	 DEFAULT 1,
	 created_at DATETIME2 NOT NULL
	  CONSTRAINT df_proveedor_create_at
	 DEFAULT SYSDATETIME(),
	 update_at DATETIME2 NOT NULL
	 CONSTRAINT df_proveedor_updated_at
	 DEFAULT SYSDATETIME(),
	 CONSTRAINT pk_provedor
	 PRIMARY KEY (proveedor_id),
	 CONSTRAINT uq_proveedor_empresa
	 UNIQUE (empresa),
	 CONSTRAINT ck_proveedor_limite_credito
	 CHECK (limite_credito BETWEEN 100 AND 100000)
);
GO

CREATE TABLE contacto_proveedor(
contacto_id INT IDENTITY (1,1)
CONSTRAINT pk_contacto_proveedor
PRIMARY KEY,
nombre VARCHAR(30) NOT NULL,
apellido_paterno VARCHAR(15) NOT NULL,
apellido_materno VARCHAR(15)  NULL,
telefono VARCHAR (18) NOT NULL,
proveedor_id INT NOT NULL,
CONSTRAINT fk_contacto_proveedor_proveedor
FOREIGN KEY (proveedor_id)
REFERENCES proveedor (proveedor_id)

);
GO

INSERT INTO proveedor (empresa, limite_credito)
VALUES ('cola-cola', 78000),
       ('Pecsi', 7485),
	   ('Bimbo', 10000);

	   SELECT *
	   FROM proveedor;

	   INSERT INTO contacto_proveedor(nombre, apellido_paterno, apellido_materno, telefono, proveedor_id)
VALUES ('Luis', 'aguilar', NULL, '14585666', 1);
      

	  	   INSERT INTO contacto_proveedor(nombre, apellido_paterno, apellido_materno, telefono, proveedor_id)
VALUES ('Casilda', 'Cabeza', 'de vaca', '14585666', 1);

	   INSERT INTO contacto_proveedor(nombre, apellido_paterno, apellido_materno, telefono, proveedor_id)
VALUES ('Karen', 'Cabeza', 'Grande', '14585666', 1);

  INSERT INTO contacto_proveedor(nombre, apellido_paterno, apellido_materno, telefono, proveedor_id)
VALUES ('Arcadia', 'Puerco', 'Rosa', '14585',3);

SELECT *
FROM contacto_proveedor

TRUNCATE TABLE contacto_proveedor;
TRUNCATE TABLE proveedor; --Elimina datos de las tablas pero no las tablas y que no tenga Referencias

DROP TABLE contacto_proveedor;
DROP TABLE proveedor;
-- ON DELECT
CREATE TABLE proveedor(
     proveedor_id INT NOT NULL,
	 empresa VARCHAR(20) NOT NULL,
	 limite_credito NUMERIC(10,2) NOT NULL,
	 activo BIT NOT NULL
	 CONSTRAINT df_proveedor_activo
	 DEFAULT 1,
	 created_at DATETIME2 NOT NULL
	  CONSTRAINT df_proveedor_create_at
	 DEFAULT SYSDATETIME(),
	 update_at DATETIME2 NOT NULL
	 CONSTRAINT df_proveedor_updated_at
	 DEFAULT SYSDATETIME(),
	 CONSTRAINT pk_provedor
	 PRIMARY KEY (proveedor_id),
	 CONSTRAINT uq_proveedor_empresa
	 UNIQUE (empresa),
	 CONSTRAINT ck_proveedor_limite_credito
	 CHECK (limite_credito BETWEEN 100 AND 100000)
);
GO


CREATE TABLE contacto_proveedor(
contacto_id INT IDENTITY (1,1)
CONSTRAINT pk_contacto_proveedor
PRIMARY KEY,
nombre VARCHAR(30) NOT NULL,
apellido_paterno VARCHAR(15) NOT NULL,
apellido_materno VARCHAR(15)  NULL,
telefono VARCHAR (18) NOT NULL,
proveedor_id INT NOT NULL,
CONSTRAINT fk_contacto_proveedor_proveedor
FOREIGN KEY (proveedor_id)
REFERENCES proveedor (proveedor_id)
ON DELETE NO ACTION
ON UPDATE NO ACTION 

);
GO

INSERT INTO proveedor (empresa, limite_credito)
VALUES ('cola-cola', 78000),
       ('Pecsi', 7485),
	   ('Bimbo', 10000);

	   SELECT *
	   FROM proveedor;

	   
	   INSERT INTO contacto_proveedor(nombre, apellido_paterno, apellido_materno, telefono, proveedor_id)
VALUES ('Luis', 'aguilar', NULL, '14585666', 1);
      

	  	   INSERT INTO contacto_proveedor(nombre, apellido_paterno, apellido_materno, telefono, proveedor_id)
VALUES ('Casilda', 'Cabeza', 'de vaca', '14585666', 1);

SELECT *
FROM contacto_proveedor

--Eliminar el padre no action

DELETE FROM contacto_provedor
WHERE proveedor_id = 1;

DELETE FROM proveedor
WHERE provedor_id = 1;

-- ALTER




-- TODO: se debe revisar el ON UPDATE NO ACTION Y LAS DEMAS INTEGRIDADES REFERENCIALES

-- llave recursiva
gerente_ssn INT NULL
CONSTRAINT fk_empleado_empleado
FOREIGN KEY (gerente_ssn)
REFERENCES empleado(ssn),