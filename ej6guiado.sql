CREATE DATABASE CentroEducativo;
USE CentroEducativo;
CREATE TABLE PROFESORES (
    nifPro VARCHAR(9) PRIMARY KEY,
    nombrePro VARCHAR(50) UNIQUE,
    apellido1Pro VARCHAR(50),
    apellido2Pro VARCHAR(50),
    direccionPro VARCHAR(100),
    titulacion VARCHAR(100),
    salario DECIMAL(10,2) NOT NULL);
CREATE TABLE CURSOS (
    codigoCur INT PRIMARY KEY,
    nombreCur VARCHAR(100) UNIQUE,
    nifPro VARCHAR(9),
    maxAlumnos INT,
    fechaInicio DATE,
    fechaFin DATE,
    numHoTo INT NOT NULL,
    CONSTRAINT chk_fechas CHECK (fechaInicio <= fechaFin),
    FOREIGN KEY (nifPro) REFERENCES PROFESORES(nifPro)
    ON DELETE CASCADE);
CREATE TABLE ALUMNOS (
    nifAlu VARCHAR(9) PRIMARY KEY,
    nombreAlu VARCHAR(50),
    apellido1Alu VARCHAR(50),
    apellido2Alu VARCHAR(50),
    direccionAlu VARCHAR(100),
    sexoAlu CHAR(1),
    fechaNac DATE,
    cursoAlu INT,
    CONSTRAINT chk_sexo CHECK (sexoAlu IN ('H','M')),
    FOREIGN KEY (cursoAlu) REFERENCES CURSOS(codigoCur)
    ON DELETE CASCADE);