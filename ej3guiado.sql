-- 1. Crear base de datos
CREATE DATABASE entradas;
-- 2. Activar base de datos
USE entradas;
-- Tabla RECINTOS
CREATE TABLE recintos (
    id_recinto INT AUTO_INCREMENT,
    nombre VARCHAR(100),
    direccion VARCHAR(150),
    ciudad VARCHAR(100),
    capacidad INT,
    CONSTRAINT PK_Recintos PRIMARY KEY (id_recinto));
-- Tabla ESPECTADORES
CREATE TABLE espectadores (
    id_espectador INT AUTO_INCREMENT,
    nombre VARCHAR(100),
    email VARCHAR(100),
    telefono VARCHAR(15),
    CONSTRAINT PK_Espectadores PRIMARY KEY (id_espectador));
-- Tabla ZONA_RECINTOS
CREATE TABLE zona_recintos (
    id_zona INT AUTO_INCREMENT,
    id_recinto INT,
    nombre_zona VARCHAR(100),
    CONSTRAINT PK_Zona_Recintos PRIMARY KEY (id_zona),
    CONSTRAINT FK_Zona_Recinto FOREIGN KEY (id_recinto)
        REFERENCES recintos(id_recinto));
-- Tabla ESPECTACULOS
CREATE TABLE espectaculos (
    id_espectaculo INT AUTO_INCREMENT,
    nombre VARCHAR(150),
    tipo VARCHAR(50),
    CONSTRAINT PK_Espectaculos PRIMARY KEY (id_espectaculo));
-- Tabla REPRESENTACIONES
CREATE TABLE representaciones (
    id_representacion INT AUTO_INCREMENT,
    id_espectaculo INT,
    id_recinto INT,
    fecha DATE,
    hora TIME,
    CONSTRAINT PK_Representaciones PRIMARY KEY (id_representacion),
    CONSTRAINT FK_Rep_Espectaculo FOREIGN KEY (id_espectaculo)
        REFERENCES espectaculos(id_espectaculo),
    CONSTRAINT FK_Rep_Recinto FOREIGN KEY (id_recinto)
        REFERENCES recintos(id_recinto));
-- Tabla PRECIOS_ESPECTACULOS
CREATE TABLE precios_espectaculos (
    id_precio INT AUTO_INCREMENT,
    id_espectaculo INT,
    id_zona INT,
    precio DECIMAL(8,2),
    CONSTRAINT PK_Precios PRIMARY KEY (id_precio),
    CONSTRAINT FK_Precio_Espectaculo FOREIGN KEY (id_espectaculo)
        REFERENCES espectaculos(id_espectaculo),
    CONSTRAINT FK_Precio_Zona FOREIGN KEY (id_zona)
        REFERENCES zona_recintos(id_zona));
-- Tabla ASIENTOS
CREATE TABLE asientos (
    id_asiento INT AUTO_INCREMENT,
    id_zona INT,
    fila VARCHAR(5),
    numero INT,
    CONSTRAINT PK_Asientos PRIMARY KEY (id_asiento),
    CONSTRAINT FK_Asiento_Zona FOREIGN KEY (id_zona)
        REFERENCES zona_recintos(id_zona));
-- Tabla ENTRADAS
CREATE TABLE entradas (
    id_entrada INT AUTO_INCREMENT,
    id_representacion INT,
    id_asiento INT,
    id_espectador INT,
    fecha_compra DATE,
    CONSTRAINT PK_Entradas PRIMARY KEY (id_entrada),
    CONSTRAINT FK_Entrada_Representacion FOREIGN KEY (id_representacion)
        REFERENCES representaciones(id_representacion),
    CONSTRAINT FK_Entrada_Asiento FOREIGN KEY (id_asiento)
        REFERENCES asientos(id_asiento),
    CONSTRAINT FK_Entrada_Espectador FOREIGN KEY (id_espectador)
        REFERENCES espectadores(id_espectador));