# Diccionario de datos de la base de datos control Escolar 

1. informacion general

| Elemento | Valor|
| :--- | :--- |
| Proyecto | Sistema de Control Escolar|
| Version | 1.0 |
| Fecha | Junio 2026 |
| Elaboro | Kevin Garcia Almazan |
| SGBD | SQLServer |

2. Descripcion del Sistema de Base de Datos

El sistema administra 

- Carreras
- Alumnos
- Profesores
- Materias
- Grupos
- Inscripciones

Permite controlar la oferta educativa y la inscripcion de los estudiantes 

3. Catalogo de Restricciones Utilizadas

| Codigo | Significado|
| :--- | :--- |
| pk | Primary Key|
| FK | Foreign Key |
| NN | Not NUll |
| UQ | Unique |
| AI | Auto Increment |
| CK | Check |
| DF | Default |

4. Diccionario de Datos

**Tabla:** Carrera

**Descripcion:** _Almacena las carreras ofertadas por la Univeridad_

| Campo | Tipo | Longitud | Restricciones | Descripcion |
| :--- | :--- | :--- | :--- | :--- |
| id_Carrera | INT | - | PK, AI, NN | Identificador unico de la Carrera |
| nombre | VARCHAR | 100 | UQ, NN | CNombre de la carrera |
| duracion_cuatrimestre | INT | - | NN, CK(>0) | Duracion del Cuatrimestre |

---

**Tabla:** Alumno

**Descripcion:** _Almacena la informacion de los Estudiantes_

| Campo | Tipo | Longitud | Restricciones | Descripcion |
| :--- | :--- | :--- | :--- | :--- |
| id_alumno | INT | - | PK, AI, NN | Identificador unico del Alumno|
| Matricula | VARCHAR | 10 | UQ, NN | Matricula Institucional |
| nombre | VARCHAR | 50 | NN| Nombre del estudiante |
| Apellido_paterno| VARCHAR | 50 | NN | Apellido paterno |
| Apellido_materno| VARCHAR | 50 | NULL | Apellido Materno |
| Correo| VARCHAR | 100 | UQ, NN | Correo institucional del Alumno|
| fecha_nacimiento| DATE | - | NN | Fecha de nacimiento |
| id_carrera| INT | - | FK, NN | Carrera ala que pertenece |


5. Relaciones

| Relacion | Cardinalidad | Descripcion |
|:----------|:---------:|----------:|
| Carrea -> Alumno    | 1:N   | Una carrera tiene muchos Alumnos    |
| Carrera -> Materia   | 1:N    | Una carrera tiene muchas materias   |
| Profesores -> Grupo    | 1:N    | Un profesor puede impartir a varios grupos    |
| Materia -> Grupo    | 1:N    | Una materia puede abris¡rse en varios grupos    |
| Alumno -> Inscripcion    | 1:N    | Un Alumno puede tener varias inscripciones    |
| Grupo -> Inscripcion    | 1:N    | Un grupo puede tener muchos alumnos    |


6. Matriz de Claves Foraneas

| Tabla | Campo FK | Referencia |
|:----------|:---------:|----------:|
| Alumno    | id_carrera    | carrera (id_carrera)   |
| Materia    | id_carrera    | carrera (id_carrera)    |
| Grupo    | id_profesor    | profesor (id_profesor)   |
| Grupo    | id_materia    | Materia (id_materia)   |
| Inscripcion    | id_alumno    | Alumno (id_alumno)   |
| Inscripcion    | id_grupo    | Grupo (id_grupo)   |

7. Integridad Referencial

| Regla| Descripcion |
| :--- | :--- |
| IR-01| No se puede registrar un alumno con una carrera inexistencia |
| IR-02| No se puede crear un grupo para una materia inexistente |
| IR-03| No se puede crear un grupo para un profesor inexistente |

8. Reglas del Negocio

| Codigo| Regla |
| :--- | :--- |
| RN-01| Un alumno pernenece solo a una sola carrera |
| RN-02| Una carrera puede tener muchos alumnos |
| RN-03| Una carrera puede tener muchas materias |

9. Diagrama Relacional








