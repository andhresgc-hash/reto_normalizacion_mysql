DROP DATABASE IF EXISTS Universidad4;
CREATE DATABASE Universidad4;
USE Universidad4;

CREATE TABLE Depto_4FN (
    DeptoID INT PRIMARY KEY,
    NombreDepto VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Profesor_4FN (
    ProfesorID INT PRIMARY KEY,
    NombreProfesor VARCHAR(100),
    DeptoID INT,
    CONSTRAINT fk_depto_profesor_4fn
        FOREIGN KEY (DeptoID) REFERENCES Depto_4FN(DeptoID)
);

CREATE TABLE Curso_4FN (
    CursoID INT PRIMARY KEY,
    NombreCurso VARCHAR(100),
    ProfesorID INT,
    CONSTRAINT fk_profesor_curso_4fn
        FOREIGN KEY (ProfesorID) REFERENCES Profesor_4FN(ProfesorID)
);

CREATE TABLE Estudiante_4FN (
    EstudianteID INT PRIMARY KEY,
    NombreEstudiante VARCHAR(100)
);

CREATE TABLE Inscripcion_4FN (
    EstudianteID INT,
    CursoID INT,
    PRIMARY KEY (EstudianteID, CursoID),
    CONSTRAINT fk_estudiante_inscripcion_4fn
        FOREIGN KEY (EstudianteID) REFERENCES Estudiante_4FN(EstudianteID),
    CONSTRAINT fk_curso_inscripcion_4fn
        FOREIGN KEY (CursoID) REFERENCES Curso_4FN(CursoID)
);