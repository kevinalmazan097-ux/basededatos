CREATE DATABASE EJEMPLOBD
GO

USE EJEMPLOBD;
GO

--SQL-LDD
CREaTE TABLE categoria(
categoria_id int not null,
nombre varchar(50) not null,
CONSTRAINT pk_categoria
PRIMARY KEY (categoria_id)
);

CREATE TABLE producto(
producto_id INT not null PRIMARY KEY,
nombre VARCHAR(50) NOT NULL,
precio MONEY NOT NULL,
existencia INT NOT NULL,
categoria_id int NOT NULL,
CONSTRAINT fk_producto_categoria
FOREIGN KEY (categoria_id)
REFERENCES categoria (categoria_id)
);