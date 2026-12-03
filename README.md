# Normalización de Bases de Datos – Universidad

## 1. Primera Forma Normal (1FN)

**¿Cómo se identifica?**

La clave para identificar la primera forma normal es revisar que cada campo tenga un solo dato. Es decir, que no existan varios datos en una misma celda ni listas dentro de una columna.

**¿Qué se hizo?**

Se creó una tabla llamada `Universidad_1FN`, donde se guardó toda la información de estudiantes, cursos, profesores y departamentos.

Se utilizó `EstudianteID` y `CursoID` como clave primaria compuesta.

**En palabras sencillas:** Cada casilla debe tener un solo dato y no se deben guardar listas dentro de una misma celda.

## 2. Segunda Forma Normal (2FN)

**¿Cómo se identifica?**

La clave para identificar la segunda forma normal es buscar si existen datos que dependen solamente de una parte de una clave primaria compuesta.

Por ejemplo, si tenemos una clave formada por `EstudianteID` y `CursoID`, el nombre del estudiante depende solamente de `EstudianteID`, mientras que el nombre del curso depende solamente de `CursoID`.

Esto significa que hay dependencias parciales y es necesario separar la información.

**¿Qué se hizo?**

Se dividió la información en tres tablas:

- `Estudiante_2FN`: guarda el ID y el nombre de cada estudiante.
- `Curso_2FN`: guarda la información de los cursos, profesores y departamentos.
- `Inscripcion_2FN`: relaciona a los estudiantes con los cursos.

**En palabras sencillas:** Se identifica buscando datos que dependan solamente de una parte de la clave primaria compuesta. Para solucionarlo, se separan en tablas diferentes.

## 3. Tercera Forma Normal (3FN)

**¿Cómo se identifica?**

La clave para identificar la tercera forma normal es buscar si un dato depende de otro dato que no sea la clave primaria.

Por ejemplo, en nuestro ejercicio, el departamento depende del profesor y no directamente del curso. Si guardamos toda esa información en una sola tabla, podemos terminar repitiendo los datos del departamento.

A esto se le conoce como dependencia transitiva.

**¿Qué se hizo?**

Se organizaron los datos en cinco tablas:

- `Departamento_3FN`: guarda los departamentos.
- `Profesor_3FN`: guarda los profesores y el departamento al que pertenecen.
- `Curso_3FN`: guarda los cursos y el profesor encargado.
- `Estudiante_3FN`: guarda los estudiantes.
- `Inscripcion_3FN`: relaciona los estudiantes con los cursos.

**En palabras sencillas:** Se identifica cuando un dato depende de otro dato que no es la clave primaria. La solución es separar esa información en su propia tabla.

## 4. Cuarta Forma Normal (4FN)

**¿Cómo se identifica?**

La clave para identificar la cuarta forma normal es buscar si una tabla tiene dos o más relaciones independientes de varios valores que generan combinaciones y repeticiones innecesarias.

Por ejemplo, imaginemos que un estudiante puede tener varios deportes y varios idiomas. Los deportes no dependen de los idiomas, son dos datos independientes. Si se guardan juntos en una misma tabla, se pueden generar muchas combinaciones repetidas.

Esto se conoce como dependencia multivaluada.

**¿Qué se hizo?**

Se mantuvo la información organizada en cinco tablas:

- `Depto_4FN`: almacena los departamentos.
- `Profesor_4FN`: almacena los profesores y su departamento.
- `Curso_4FN`: almacena los cursos y sus profesores.
- `Estudiante_4FN`: almacena los estudiantes.
- `Inscripcion_4FN`: relaciona a los estudiantes con los cursos.

**En palabras sencillas:** Se identifica cuando existen dos o más grupos de datos independientes que pueden generar muchas combinaciones. Para solucionarlo, se separan esas relaciones en tablas diferentes.

## Conclusión

Con este ejercicio pude comprender que cada forma normal tiene una manera diferente de identificar los problemas de una base de datos:

- **1FN:** identificar si hay varios datos en una misma celda.
- **2FN:** identificar si un dato depende solamente de una parte de la clave primaria compuesta.
- **3FN:** identificar si un dato depende de otro dato que no es la clave primaria (dependencia transitiva).
- **4FN:** identificar si existen varias relaciones independientes de varios valores en una misma tabla (dependencias multivaluadas).

La normalización permite organizar mejor la información, evitar repeticiones y facilitar el manejo de una base de datos.
