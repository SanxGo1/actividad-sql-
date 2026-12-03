# Normalización Base de Datos Universidad

Este proyecto parte de una sola tabla llamada `Universidad` que tenía todo mezclado y la lleva paso a paso hasta la forma normal de Boyce-Codd. Se usó MySQL 8 y MySQL Workbench.

## Archivos

- `universidad.sql` crea todas las bases de datos, una por cada paso de la normalización
- `universidad.mwb` modelo de MySQL Workbench con las tablas finales
- `diagrama_ER.png` diagrama entidad relación del resultado final

![Diagrama ER](diagrama_ER.png)

## Punto de partida

La tabla original tenía estos campos

```
EstudianteID, NombreEstudiante, CursoID, NombreCurso, ProfesorID, NombreProfesor, Departamento
```

y presentaba los tres problemas del ejercicio

- **Redundancia** los nombres de cursos, profesores y departamentos se repetían en cada fila
- **Dependencia parcial** varios campos dependían solo de una parte de la clave compuesta
- **Dependencia transitiva** algunos campos dependían de otros que tampoco eran clave

Supuestos que usé: un curso lo dicta un solo profesor, un profesor pertenece a un solo departamento y un estudiante puede estar en varios cursos.

## 1FN

La tabla no tenía clave primaria, así que definí `(EstudianteID, CursoID)`. También separé el nombre y el apellido de estudiantes y profesores para que cada campo guarde un solo dato.

## 2FN

Los datos del estudiante dependían solo de `EstudianteID` y los del curso solo de `CursoID`, o sea dependencias parciales. Por eso quedaron tres tablas

- `Estudiante`
- `Curso`
- `Inscripcion` que une estudiantes con cursos

## 3FN

En `Curso` los datos del profesor dependían de `ProfesorID` y no del curso, lo que era una dependencia transitiva. Creé la tabla `Profesor` y dejé en `Curso` solo la llave foránea.

## FNBC

Revisé que todos los determinantes fueran clave y ya se cumplía. Aun así el departamento seguía escrito como texto en cada profesor, y un error de tipeo ya dejaba datos inconsistentes. Entonces lo pasé a su propia tabla `Departamento` y `Profesor` lo referencia con `DepartamentoID`. También puse `UNIQUE` en `NombreCurso` y `NombreDepartamento`.

Como `Inscripcion` solo tiene las dos llaves, no hay dependencias multivaluadas y el modelo también cumple la 4FN.

## Resultado final

```
Estudiante(EstudianteID, NombreEstudiante, ApellidoEstudiante)
Departamento(DepartamentoID, NombreDepartamento)
Profesor(ProfesorID, NombreProfesor, ApellidoProfesor, DepartamentoID)
Curso(CursoID, NombreCurso, ProfesorID)
Inscripcion(EstudianteID, CursoID)
```

## Cómo usarlo

```bash
mysql -u root -p < universidad.sql
```

La base final se llama `universidad`. Para abrir el modelo gráfico basta con abrir `universidad.mwb` en MySQL Workbench.
