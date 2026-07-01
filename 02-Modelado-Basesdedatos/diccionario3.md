# Diccionario de Datos de la Base de Datos Inscripción Escolar

## 1. Información General

| Elemento | Valor |
| :--- | :--- |
| Proyecto | Sistema de Inscripción Escolar |
| Versión | 1.0 |
| Fecha | Junio 2026 |
| Elaboró | Kevin Garcia Almazán |
| SGBD | SQL Server |

---

# 2. Descripción del Sistema de Base de Datos

El sistema administra la información de los alumnos, las materias disponibles y las inscripciones realizadas.

Permite controlar:

- Alumnos
- Materias
- Inscripciones

El sistema permite registrar a los alumnos y controlar las materias en las que se encuentran inscritos.

---

# 3. Catálogo de Restricciones Utilizadas

| Código | Significado |
| :--- | :--- |
| PK | Primary Key |
| FK | Foreign Key |
| NN | Not Null |
| UQ | Unique |
| AI | Auto Increment |
| CK | Check |
| DF | Default |

---

# 4. Diccionario de Datos

## Tabla: Alumno

**Descripción:** Almacena la información de los estudiantes.

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :--- | :--- | :--- |
| NumControl | INT | - | PK, NN | Identificador del alumno |
| Nombre | VARCHAR | 40 | NN | Nombre del alumno |
| Carrera | VARCHAR | 50 | NN | Carrera que cursa |

---

## Tabla: Materia

**Descripción:** Almacena las materias disponibles.

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :--- | :--- | :--- |
| ClaveMateria | INT | - | PK, NN | Identificador de la materia |
| NombreMateria | VARCHAR | 50 | NN | Nombre de la materia |
| Creditos | INT | - | NN | Créditos de la materia |

---

## Tabla: Inscribe

**Descripción:** Registra la inscripción de los alumnos en las materias.

| Campo | Tipo | Longitud | Restricciones | Descripción |
| :--- | :--- | :--- | :--- | :--- |
| Folio | INT | - | PK, NN | Identificador de la inscripción |
| Fecha | DATE | - | NN | Fecha de inscripción |
| NumControl | INT | - | FK, NN | Alumno inscrito |
| ClaveMateria | INT | - | FK, NN | Materia inscrita |

---

# 5. Relaciones

| Relación | Cardinalidad | Descripción |
| :--- | :---: | :--- |
| Alumno → Inscribe | 1:N | Un alumno puede realizar varias inscripciones. |
| Materia → Inscribe | 1:N | Una materia puede tener muchos alumnos inscritos. |

---

# 6. Matriz de Claves Foráneas

| Tabla | Campo FK | Referencia |
| :--- | :--- | :--- |
| Inscribe | NumControl | Alumno (NumControl) |
| Inscribe | ClaveMateria | Materia (ClaveMateria) |

---

# 7. Integridad Referencial

| Regla | Descripción |
| :--- | :--- |
| IR-01 | No se puede registrar una inscripción para un alumno inexistente. |
| IR-02 | No se puede registrar una inscripción para una materia inexistente. |

---

# 8. Reglas del Negocio

| Código | Regla |
| :--- | :--- |
| RN-01 | Un alumno puede inscribirse en varias materias. |
| RN-02 | Una materia puede tener varios alumnos inscritos. |
| RN-03 | Toda inscripción debe pertenecer a un alumno registrado. |
| RN-04 | Toda inscripción debe corresponder a una materia existente. |

---

# 9. Diagrama Relacional

![Solucion Eje2](../img/ER_Ejercicio3.png)