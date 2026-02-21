-- EJERCICIO 1 PRACTICA TU MISMO
CREATE DATABASE ventas;
USE ventas;
CREATE TABLE comercial (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50),
    primer_apellido VARCHAR(50),
    ciudad VARCHAR(50),
    comision DECIMAL(5,2)
);
CREATE TABLE cliente (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50),
    primer_apellido VARCHAR(50),
    ciudad VARCHAR(50),
    categoria INT,
    id_comercial INT,
    FOREIGN KEY (id_comercial) REFERENCES comercial(id)
);
ALTER DATABASE ventas CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
ALTER TABLE cliente 
MODIFY nombre VARCHAR(100) NOT NULL;
DESCRIBE cliente;
ALTER TABLE cliente 
CHANGE primer_apellido apellido1 VARCHAR(100) NOT NULL;
ALTER TABLE cliente 
ADD apellido2 VARCHAR(100) NULL AFTER apellido1;
ALTER TABLE cliente 
DROP COLUMN categoria;
ALTER TABLE comercial 
MODIFY comision DECIMAL(5,2) DEFAULT 10;