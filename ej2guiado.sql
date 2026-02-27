-- 1. Crear base de datos
CREATE DATABASE restaurante;
-- 2. Activar base de datos
USE restaurante;
-- 3. Crear tabla CLIENTES
CREATE TABLE clientes (
    id_cliente VARCHAR(10),
    nom_cli VARCHAR(30),
    direccion VARCHAR(30),
    localidad VARCHAR(30),
    telefono CHAR(9) NOT NULL,
    CONSTRAINT PK_Clientes_Id_Cliente PRIMARY KEY (id_cliente),
    CONSTRAINT UQ_Clientes_Telefono UNIQUE (telefono));
-- 4. Crear tabla PEDIDOS
CREATE TABLE pedidos (
    id_pedido VARCHAR(10),
    id_cliente VARCHAR(10),
    fecha DATE,
    importe DECIMAL(10,2) NOT NULL,
    CONSTRAINT PK_Pedidos_Id_Pedido PRIMARY KEY (id_pedido));
-- 5. Crear tabla PLATOS
CREATE TABLE platos (
    id_plato VARCHAR(10),
    desc_plato VARCHAR(100),
    ingredientes VARCHAR(100),
    precio DECIMAL(10,2) NOT NULL,
    CONSTRAINT PK_Platos_Id_Plato PRIMARY KEY (id_plato),
    CONSTRAINT CHK_Platos_Precio CHECK (precio BETWEEN 1 AND 1000));
-- 6. Crear tabla DETALLE_PEDIDO
CREATE TABLE detalle_pedido (
    id_pedido VARCHAR(10),
    id_plato VARCHAR(10),
    num_platos INT(2) NOT NULL,
    CONSTRAINT PK_Detalle_Pedidos PRIMARY KEY (id_pedido, id_plato),
    CONSTRAINT FK_Detalle_Id_Pedido FOREIGN KEY (id_pedido)
        REFERENCES pedidos(id_pedido),
    CONSTRAINT FK_Detalle_Id_Plato FOREIGN KEY (id_plato)
        REFERENCES platos(id_plato));
-- 7. Añadir campo codigo_postal
ALTER TABLE clientes
ADD codigo_postal INT(5);
-- 8. Añadir clave foránea en pedidos
ALTER TABLE pedidos
ADD CONSTRAINT FK_Pedidos_Id_Cliente
FOREIGN KEY (id_cliente)
REFERENCES clientes(id_cliente);