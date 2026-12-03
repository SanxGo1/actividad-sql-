DROP DATABASE IF EXISTS universidad_original;
CREATE DATABASE universidad_original CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE universidad_original;

CREATE TABLE Universidad (
  EstudianteID int,
  NombreEstudiante varchar(100),
  CursoID int,
  NombreCurso varchar(100),
  ProfesorID int,
  NombreProfesor varchar(100),
  Departamento varchar(100)
);


DROP DATABASE IF EXISTS universidad_1fn;
CREATE DATABASE universidad_1fn CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE universidad_1fn;

CREATE TABLE Universidad (
  EstudianteID int NOT NULL,
  NombreEstudiante varchar(50) NOT NULL,
  ApellidoEstudiante varchar(50) NOT NULL,
  CursoID int NOT NULL,
  NombreCurso varchar(100) NOT NULL,
  ProfesorID int NOT NULL,
  NombreProfesor varchar(50) NOT NULL,
  ApellidoProfesor varchar(50) NOT NULL,
  Departamento varchar(100) NOT NULL,
  PRIMARY KEY (EstudianteID, CursoID)
);


DROP DATABASE IF EXISTS universidad_2fn;
CREATE DATABASE universidad_2fn CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE universidad_2fn;

CREATE TABLE Estudiante (
  EstudianteID int NOT NULL,
  NombreEstudiante varchar(50) NOT NULL,
  ApellidoEstudiante varchar(50) NOT NULL,
  PRIMARY KEY (EstudianteID)
);

CREATE TABLE Curso (
  CursoID int NOT NULL,
  NombreCurso varchar(100) NOT NULL,
  ProfesorID int NOT NULL,
  NombreProfesor varchar(50) NOT NULL,
  ApellidoProfesor varchar(50) NOT NULL,
  Departamento varchar(100) NOT NULL,
  PRIMARY KEY (CursoID)
);

CREATE TABLE Inscripcion (
  EstudianteID int NOT NULL,
  CursoID int NOT NULL,
  PRIMARY KEY (EstudianteID, CursoID),
  CONSTRAINT fk_inscripcion_estudiante FOREIGN KEY (EstudianteID)
    REFERENCES Estudiante (EstudianteID)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_inscripcion_curso FOREIGN KEY (CursoID)
    REFERENCES Curso (CursoID)
    ON UPDATE CASCADE ON DELETE CASCADE
);


DROP DATABASE IF EXISTS universidad_3fn;
CREATE DATABASE universidad_3fn CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE universidad_3fn;

CREATE TABLE Estudiante (
  EstudianteID int NOT NULL,
  NombreEstudiante varchar(50) NOT NULL,
  ApellidoEstudiante varchar(50) NOT NULL,
  PRIMARY KEY (EstudianteID)
);

CREATE TABLE Profesor (
  ProfesorID int NOT NULL,
  NombreProfesor varchar(50) NOT NULL,
  ApellidoProfesor varchar(50) NOT NULL,
  Departamento varchar(100) NOT NULL,
  PRIMARY KEY (ProfesorID)
);

CREATE TABLE Curso (
  CursoID int NOT NULL,
  NombreCurso varchar(100) NOT NULL,
  ProfesorID int NOT NULL,
  PRIMARY KEY (CursoID),
  CONSTRAINT fk_curso_profesor FOREIGN KEY (ProfesorID)
    REFERENCES Profesor (ProfesorID)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Inscripcion (
  EstudianteID int NOT NULL,
  CursoID int NOT NULL,
  PRIMARY KEY (EstudianteID, CursoID),
  CONSTRAINT fk_inscripcion_estudiante FOREIGN KEY (EstudianteID)
    REFERENCES Estudiante (EstudianteID)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_inscripcion_curso FOREIGN KEY (CursoID)
    REFERENCES Curso (CursoID)
    ON UPDATE CASCADE ON DELETE CASCADE
);


DROP DATABASE IF EXISTS universidad;
CREATE DATABASE universidad CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE universidad;

CREATE TABLE Estudiante (
  EstudianteID int NOT NULL,
  NombreEstudiante varchar(50) NOT NULL,
  ApellidoEstudiante varchar(50) NOT NULL,
  PRIMARY KEY (EstudianteID)
);

CREATE TABLE Departamento (
  DepartamentoID int NOT NULL,
  NombreDepartamento varchar(100) NOT NULL,
  PRIMARY KEY (DepartamentoID),
  CONSTRAINT uq_departamento_nombre UNIQUE (NombreDepartamento)
);

CREATE TABLE Profesor (
  ProfesorID int NOT NULL,
  NombreProfesor varchar(50) NOT NULL,
  ApellidoProfesor varchar(50) NOT NULL,
  DepartamentoID int NOT NULL,
  PRIMARY KEY (ProfesorID),
  CONSTRAINT fk_profesor_departamento FOREIGN KEY (DepartamentoID)
    REFERENCES Departamento (DepartamentoID)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Curso (
  CursoID int NOT NULL,
  NombreCurso varchar(100) NOT NULL,
  ProfesorID int NOT NULL,
  PRIMARY KEY (CursoID),
  CONSTRAINT uq_curso_nombre UNIQUE (NombreCurso),
  CONSTRAINT fk_curso_profesor FOREIGN KEY (ProfesorID)
    REFERENCES Profesor (ProfesorID)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Inscripcion (
  EstudianteID int NOT NULL,
  CursoID int NOT NULL,
  PRIMARY KEY (EstudianteID, CursoID),
  CONSTRAINT fk_inscripcion_estudiante FOREIGN KEY (EstudianteID)
    REFERENCES Estudiante (EstudianteID)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_inscripcion_curso FOREIGN KEY (CursoID)
    REFERENCES Curso (CursoID)
    ON UPDATE CASCADE ON DELETE CASCADE
);
