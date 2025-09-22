CREATE DATABASE libreriavirtual;

USE libreriavirtual

CREATE TABLE clientes (
cliente_id INT PRIMARY KEY,
nombre VARCHAR(30),
email VARCHAR (30),
contraseña VARCHAR(10),
telefono INT,
);

CREATE TABLE genero (
genero_id INT PRIMARY KEY,
nombre_genero VARCHAR (30)
);

 CREATE TABLE autores (
 autor_id INT PRIMARY KEY,
 nombre_autor VARCHAR(30),
 );

CREATE TABLE libros (
libro_id INT PRIMARY KEY,
titulo VARCHAR (30),
autor_id INT FOREIGN KEY REFERENCES  autores (autor_id),
genero_id INT FOREIGN KEY REFERENCES genero (genero_id),
precio DECIMAL,
);

CREATE TABLE compras (
compra_id INT PRIMARY KEY,
cliente_id INT FOREIGN KEY REFERENCES clientes (cliente_id),
libro_id INT FOREIGN KEY REFERENCES libros (libro_id),
fecha_compra DATE,
cantidad INT,
total DECIMAL
);