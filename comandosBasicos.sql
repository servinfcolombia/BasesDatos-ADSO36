-- Comandos usados frecuentemente en base de datos.
DROP DATABASE adso_36; -- que borre la base de datos
CREATE DATABASE adso_36; -- estoy creando la base de datos
USE adso_36; -- con este comando o sentencia, esto forzando el uso de la base de datos referenciada.
CREATE TABLE lector(
	codigoLector INT AUTO_INCREMENT PRIMARY KEY,
    nombres VARCHAR (50) NOT NULL,
    apPaterno VARCHAR (30) NOT NULL,
    apMaterno VARCHAR (30)
);

SHOW TABLES; -- Muestra las tablas
DESCRIBE lector; -- Describe la extructura de la tabla.