CREATE DATABASE pruebabd;

CREATE TABLE tbl1(
id  INT, 
nombre VARCHAR(30)
);
INSERT INTO tbl1
VALUE (1, 'Pepito'),
      (2, 'Luis'),
       (3, 'Luar');
       
SELECT *
FROM tbl1;



Create table Alumno(
id_alumno INT NOT NULL PRIMARY KEY,
nombre Varchar(30) NOT NULL,
apellido_1 Varchar(15) NOT NULL,
apellido_2 Varchar(15) NULL,
telefono varchar(13),
calle Varchar(50) NOT NULL,
numero_interior INT,
numero_exterior INT,
fecha_nACI DATE NOT NULL,


);

INSERT INTO ALUMNO
VALUES(1, 'Kevin', 'Garcia',NULL,'+5544836283','INFIERNO', 666,NULL, '2007-02-18');

INSERT INTO ALUMNO(id_alumno, nombre, apellido_1,calle, fecha_nACI)
VALUES(2, 'jose luis','Gallardo','angel','1983,877+');

INSERT INTO ALUMNO(id_alumno, nombre, apellido_1,apellido_2,calle, fecha_nACI)
VALUES(3, 'jimena ','VALDEZ','Delgadillo','5 de mayo','2007-06-12');

select *, DATEDIFF(YEAR, fecha_naci,GETDATE()) AS edad 
from Alumno


Create table categoria2(
categoria_id int NOT NULL PRIMARY KEY,
nombre varchar(20) not null,
);

CREATE TABLE productos2(
Producto_id int not null primary key,
nombre varchar(20) not null,
precio money not null,
existencia int not null,
categoria_id int null,
constraint fk_producto2_categoria2
FOREIGN KEY (categoria_id)
REFERENCES categoria2(categoria_id)
);
 
 select *from categoria2;

 select * from productos2;

 WHERE categoria_id =1;