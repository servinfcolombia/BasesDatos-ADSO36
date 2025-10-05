-- 1. Eliminar una tabla que no tiene claves foráneas
DROP TABLE IF EXISTS eps;

-- 2. Intentar eliminar una tabla con claves foráneas (por ejemplo, municipio)
-- Esto dará error si hay usuarios que dependen de ella:
DROP TABLE municipio;

-- Solución: primero eliminar los datos dependientes o desactivar restricciones (no recomendado en producción)
-- Ejemplo: eliminar usuarios primero
DELETE FROM usuario WHERE municipio_id = 1;
-- Luego sí podrías eliminar municipio si ya no tiene dependencias

-- 3. Eliminar todas las tablas de la base de datos (¡CUIDADO!)
DROP TABLE IF EXISTS usuario;
DROP TABLE IF EXISTS municipio;
DROP TABLE IF EXISTS departamento;
DROP TABLE IF EXISTS pais;
DROP TABLE IF EXISTS eps;