CREATE DATABASE Empresa;
USE Empresa;
CREATE TABLE DEPARTAMENTOS (
    idDepartamento INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) UNIQUE NOT NULL,
    presupuesto DECIMAL(12,2) NOT NULL);
CREATE TABLE TRABAJOS (
    idTrabajo INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) UNIQUE NOT NULL,
    salario_min DECIMAL(10,2) NOT NULL,
    salario_max DECIMAL(10,2) NOT NULL);
CREATE TABLE UNIVERSIDADES (
    idUniversidad INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL);
CREATE TABLE EMPLEADOS (
    idEmpleado INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    apellido1 VARCHAR(50) NOT NULL,
    apellido2 VARCHAR(50),
    sexo CHAR(1),
    fechaNacimiento DATE,
    idDepartamento INT,
    idTrabajo INT,
    CONSTRAINT chk_sexo_emp CHECK (sexo IN ('H','M')),
    FOREIGN KEY (idDepartamento) REFERENCES DEPARTAMENTOS(idDepartamento)
    ON DELETE CASCADE,
    FOREIGN KEY (idTrabajo) REFERENCES TRABAJOS(idTrabajo)
    ON DELETE CASCADE);
CREATE TABLE ESTUDIOS (
    idEmpleado INT,
    idUniversidad INT,
    titulo VARCHAR(100) NOT NULL,
    PRIMARY KEY (idEmpleado, idUniversidad),
    FOREIGN KEY (idEmpleado) REFERENCES EMPLEADOS(idEmpleado)
    ON DELETE CASCADE,
    FOREIGN KEY (idUniversidad) REFERENCES UNIVERSIDADES(idUniversidad)
    ON DELETE CASCADE);
CREATE TABLE HISTORIAL_LABORAL (
    idHistorial INT PRIMARY KEY AUTO_INCREMENT,
    idEmpleado INT,
    idTrabajo INT,
    fechaInicio DATE,
    fechaFin DATE,
    FOREIGN KEY (idEmpleado) REFERENCES EMPLEADOS(idEmpleado)
    ON DELETE CASCADE,
    FOREIGN KEY (idTrabajo) REFERENCES TRABAJOS(idTrabajo)
    ON DELETE CASCADE);
CREATE TABLE HISTORIAL_SALARIAL (
    idSalario INT PRIMARY KEY AUTO_INCREMENT,
    idEmpleado INT,
    salario DECIMAL(10,2) NOT NULL,
    fechaInicio DATE,
    fechaFin DATE,
    FOREIGN KEY (idEmpleado) REFERENCES EMPLEADOS(idEmpleado)
    ON DELETE CASCADE);