-- EJERCICIO 3 PRACTICA TU MISMO
CREATE DATABASE videoclub;
USE videoclub;
CREATE TABLE director (
    dni VARCHAR(9) PRIMARY KEY,
    nombre VARCHAR(100),
    nacionalidad VARCHAR(50)
);
CREATE TABLE pelicula (
    id_pelicula INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(100),
    nacionalidad VARCHAR(50),
    productora VARCHAR(100),
    fecha DATE,
    dni_director VARCHAR(9),
    dineroGenerado DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (dni_director) REFERENCES director(dni)
);
CREATE TABLE actor (
    id_actor INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    nacionalidad VARCHAR(50),
    sexo VARCHAR(10)
);
CREATE TABLE participa (
    id_pelicula INT,
    id_actor INT,
    tipo_participacion VARCHAR(20),
    PRIMARY KEY (id_pelicula, id_actor),
    FOREIGN KEY (id_pelicula) REFERENCES pelicula(id_pelicula),
    FOREIGN KEY (id_actor) REFERENCES actor(id_actor)
);
CREATE TABLE socio (
    dni VARCHAR(9) PRIMARY KEY,
    nombre VARCHAR(100),
    telefono VARCHAR(15),
    direccion VARCHAR(150),
    dni_avalador VARCHAR(9),
    fechanac DATE,
    FOREIGN KEY (dni_avalador) REFERENCES socio(dni)
);
CREATE TABLE ejemplar (
    id_ejemplar INT,
    id_pelicula INT,
    estado VARCHAR(50),
    PRIMARY KEY (id_ejemplar, id_pelicula),
    FOREIGN KEY (id_pelicula) REFERENCES pelicula(id_pelicula)
);
CREATE TABLE alquiler (
    id_alquiler INT PRIMARY KEY AUTO_INCREMENT,
    dni_socio VARCHAR(9),
    id_ejemplar INT,
    id_pelicula INT,
    fecha_prestamo DATE,
    fecha_devolucion DATE,
    importe DECIMAL(8,2) NOT NULL,
    FOREIGN KEY (dni_socio) REFERENCES socio(dni),
    FOREIGN KEY (id_ejemplar, id_pelicula) REFERENCES ejemplar(id_ejemplar, id_pelicula),
    CHECK (fecha_devolucion >= fecha_prestamo)
);