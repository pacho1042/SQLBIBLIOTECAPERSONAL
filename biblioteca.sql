-- =====================================================
-- Script de creación de base de datos - PostgreSQL
-- Sistema de gestión de libros, adquisiciones, autores y países
-- =====================================================

-- Eliminar tablas si ya existen (útil para pruebas repetidas)
DROP TABLE IF EXISTS adquisiciones;
DROP TABLE IF EXISTS libros;
DROP TABLE IF EXISTS autores;
DROP TABLE IF EXISTS paises;

-- =====================================================
-- Tabla: paises
-- =====================================================
CREATE TABLE paises (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(30) NOT NULL
);

-- =====================================================
-- Tabla: autores
-- Relación: N autores pertenecen a 1 país
-- =====================================================
CREATE TABLE autores (
    id SERIAL PRIMARY KEY,
    primer_nombre VARCHAR(30) NOT NULL,
    segundo_nombre VARCHAR(30),
    primer_apellido VARCHAR(30) NOT NULL,
    segundo_apellido VARCHAR(30),
    biografia VARCHAR(200),
    id_paises INT NOT NULL,
    CONSTRAINT fk_autores_paises
        FOREIGN KEY (id_paises)
        REFERENCES paises (id)
);

-- =====================================================
-- Tabla: libros
-- Relación: N libros pertenecen a 1 autor
-- =====================================================
CREATE TABLE libros (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(50) NOT NULL,
    ano_publicacion DATE,
    isbn VARCHAR(50) UNIQUE NOT NULL,
    num_pagina INT,
    id_autor INT NOT NULL,
    CONSTRAINT fk_libros_autores
        FOREIGN KEY (id_autor)
        REFERENCES autores (id)
);

-- =====================================================
-- Tabla: adquisiciones
-- Relación: 1 libro puede tener N adquisiciones
-- =====================================================
CREATE TABLE adquisiciones (
    id SERIAL PRIMARY KEY,
    id_libro INT NOT NULL,
    fecha_hora TIMESTAMP NOT NULL DEFAULT NOW(),
    precio FLOAT NOT NULL,
    lugar VARCHAR(50),
    CONSTRAINT fk_adquisiciones_libros
        FOREIGN KEY (id_libro)
        REFERENCES libros (id)
);

