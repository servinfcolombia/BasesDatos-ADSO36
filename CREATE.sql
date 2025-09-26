-- 1. Eliminar la base de datos si existe
DROP DATABASE IF EXISTS normalizacion_adso36;

-- 2. Crear la base de datos si no existe
CREATE DATABASE IF NOT EXISTS normalizacion_adso36;

-- Tabla: pais
CREATE TABLE pais (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL UNIQUE
);

-- Tabla: departamento
CREATE TABLE departamento (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    pais_id INT,
    FOREIGN KEY (pais_id) REFERENCES pais(id)
);

-- Tabla: municipio
CREATE TABLE municipio (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    departamento_id INT,
    FOREIGN KEY (departamento_id) REFERENCES departamento(id)
);

-- Tabla: eps
CREATE TABLE eps (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(50)
);

-- Tabla: usuario
CREATE TABLE usuario (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    municipio_id INT,
    eps_id INT,
    FOREIGN KEY (municipio_id) REFERENCES municipio(id),
    FOREIGN KEY (eps_id) REFERENCES eps(id)
);