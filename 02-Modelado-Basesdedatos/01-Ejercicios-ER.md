# Ejerciciso de modelo E-R

## Ejercicio 1
Un hospital registra información de sus pacientes.
> De cada paciente se almacena lo siguiente:
- Identificador
- Nombre
- Fecha de nacimiento

> De cada expediente médico se debe almacenar:
- Número de expediente.
- Fecha de apertura.
- Tipo de sangre.

> Reglas del negocio:
- Cada paciente debe tener exactamente un expediente médico.
- Cada expediente médico pertenece a un único paciente.
- No puede existir un expediente sin paciente.
- No puede existir un paciente sin expediente.

![Solucion Eje2](../img/ER_Ejercicio1.png)


## Ejercicio 2.

Una universidad administra profesores y cursos 

>De cada profesor se almacena:

- numero de profesor 
- nombre 
- especialidad

>De cada curso se almacena

-numero de curso
- Nombre del curso
- Creditos

>Reglas del negocio 

- Un profesor puede impartir varios cursos
- un curso solamente ser impartido 
por un  profesor
3. Puede existir un profesor que actualmente 
no imparta cursos
4. Todo curso debe estar asignado a un
profesor 


>Lo que se debe realizar

-Identificar y Dibujar las Entidades
- Identificar y Dibujar la Relacion  **IMPARTE**

- Determinar la Razon de Cardinalidad
- Determinar la participacion

![Solucion Eje2](../img/ER_Ejercicio2.png)


## Ejercicio 3

Una escuela administra alumnos y materias


>De cada Alumno se almacena:

- Matricula
- Nombre
- Semestre

>De cada Materia se almacena:

- Clave de la materia
- Nombre de la materia
- Creditos

> Reglas del negocio:

1. Un alumno puede inscribirse en varias
materias.
2. Una materia puede tener muchos alumnos 
inscritos
3. Puede existir una materia sin alumnos 
inscritos
4. Todo alumno debe estar inscrito en almenos una Materia
5. De cada inscripcion se desea almacenar:

  -La fecha de Inscripcion 
  -Calificacion final

Nota: La relacion se debe llamar 
**INSCRIBE**
![Solucion Eje2](../img/ER_Ejercicio3.png)

## Ejercicio 4

una empresa se dedica a la venta de productos al por mayor, y necesita registrar lo siguiente:

> de los clientes necesita almacenar

- identificardor del cliente
- Nombre del cliente , el cual es una perosna moral
s
> De los pedidos de venta

- numero de pedido
- fecha del pedido

> De los productos

- Numero de producto
- Nombre del producto
- Precio del producto

> Reglas del negocio1

1. Un cliente puede realizar muchos pedidos 
2. Cada pedido pertenece a un solo cliente 
3. Un pedido contiene variuos productos
4. Un producto puede aparecer en muchos pedidos
5. Un pedido deve contener almenos un producto 
6. Un producto puede no haber sido vendido
7. El detalle del pedido no existe sin pedido
8. El detalle ddel pedido no existe sin producto
9. El detalle del pedido almacena cantidad vendida y precio de venta 

![Solucion Eje2](../img/ER_Ejercicio4.png)

 ## Ejercicio 5

  1. The company is organized into departments. Each department has a unique name, a 
unique number, and a particular employee who manages the department.We keep track 
of the start date when that employee began managing the department. A department 
may have several locations. 
2. A department controls a number of projects, each of which has a unique name, a unique 
number, and a single location. 
3. We store each employee's name, Social Security number, address, salary, sex (gender), 
and birth date. An employee is assigned to one department, but may work on several 
projects, which are not necessarily controlled by the same department. We keep track of 
the current number of hours per week that an employee works on each project. We also 
keep track of the direct supervisor of each employee (who is another employee). 
4. We want to keep track of the dependents of each employee for insurance purposes.We 
keep each dependent's first name, sex, birth date, and relationship to the employee. 

![Solucion Eje2](../img/ER_Ejercicio5.png)