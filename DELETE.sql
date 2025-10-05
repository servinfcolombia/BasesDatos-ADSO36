USE normalizacion_adso36;

-- 1. Eliminar un usuario por su ID
DELETE FROM usuario WHERE id = 4;

-- 2. Eliminar un usuario por su correo
DELETE FROM usuario WHERE email = 'carlos@mail.com';

-- 3. Eliminar una EPS **solo si no tiene usuarios relacionados**
-- Primero verificamos:
SELECT * FROM usuario WHERE eps_id = (SELECT id FROM eps WHERE nombre = 'Nueva EPS');

-- Si no hay usuarios, podemos eliminar:
DELETE FROM eps WHERE nombre = 'Nueva EPS';

-- 4. Eliminar municipios que no tengan usuarios asociados
-- Verificamos:
SELECT * FROM municipio WHERE id NOT IN (SELECT DISTINCT municipio_id FROM usuario);

-- Eliminamos (ejemplo con Medellín si no tiene usuarios):
DELETE FROM municipio WHERE nombre = 'Medellín' AND id NOT IN (SELECT DISTINCT municipio_id FROM usuario);