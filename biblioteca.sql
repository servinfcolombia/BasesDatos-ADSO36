-- 1. Crear la base de datos si no existe
CREATE DATABASE IF NOT EXISTS biblioteca
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

-- 2. Seleccionar la base de datos para usar en el resto del script
USE biblioteca;

-- 3. Definición de tablas (mismo script anterior, ahora dentro de la BD `biblioteca`)
-- ============================================================

-- 3.1 Tabla: lector
CREATE TABLE IF NOT EXISTS lector (
    codigoLector INT AUTO_INCREMENT PRIMARY KEY,
    nombres      VARCHAR(100) NOT NULL,
    apPaterno    VARCHAR(50)  NOT NULL,
    apMaterno    VARCHAR(50)
) ENGINE=InnoDB;

-- 3.2 Tabla: editorial
CREATE TABLE IF NOT EXISTS editorial (
    codigoEditorial INT AUTO_INCREMENT PRIMARY KEY,
    editorial       VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- 3.3 Tabla: libros
CREATE TABLE IF NOT EXISTS libros (
    codigoLibro INT AUTO_INCREMENT PRIMARY KEY,
    titulo      VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

-- 3.4 Tabla: autores
CREATE TABLE IF NOT EXISTS autores (
    codigoAutor INT AUTO_INCREMENT PRIMARY KEY,
    autor       VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

-- 3.5 Tabla puente: libroAutor
CREATE TABLE IF NOT EXISTS libroAutor (
    codigoLibroAutor INT AUTO_INCREMENT PRIMARY KEY,
    codigoLibro      INT NOT NULL,
    codigoAutor      INT NOT NULL,
    CONSTRAINT fk_libroAutor_libros  FOREIGN KEY (codigoLibro) REFERENCES libros  (codigoLibro) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_libroAutor_autores FOREIGN KEY (codigoAutor) REFERENCES autores (codigoAutor) ON UPDATE CASCADE ON DELETE CASCADE,
    UNIQUE KEY uk_libroAutor (codigoLibro, codigoAutor)
) ENGINE=InnoDB;

-- 3.6 Tabla puente: libroEditorial
CREATE TABLE IF NOT EXISTS libroEditorial (
    codigoLibroEditorial INT AUTO_INCREMENT PRIMARY KEY,
    codigoLibro          INT NOT NULL,
    codigoEditorial      INT NOT NULL,
    CONSTRAINT fk_libroEditorial_libros     FOREIGN KEY (codigoLibro)     REFERENCES libros     (codigoLibro)     ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_libroEditorial_editorial  FOREIGN KEY (codigoEditorial) REFERENCES editorial (codigoEditorial) ON UPDATE CASCADE ON DELETE CASCADE,
    UNIQUE KEY uk_libroEditorial (codigoLibro, codigoEditorial)
) ENGINE=InnoDB;

-- 3.7 Tabla: devolucion
CREATE TABLE IF NOT EXISTS devolucion (
    codigoDevolucion   INT AUTO_INCREMENT PRIMARY KEY,
    codigoLibro        INT NOT NULL,
    codigoLector       INT NOT NULL,
    fechaDevolucion    DATE,
    CONSTRAINT fk_devolucion_libros  FOREIGN KEY (codigoLibro)  REFERENCES libros  (codigoLibro)  ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_devolucion_lector  FOREIGN KEY (codigoLector) REFERENCES lector  (codigoLector) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;