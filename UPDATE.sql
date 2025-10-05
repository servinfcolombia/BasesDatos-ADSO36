-- Cambiar el teléfono de una EPS
UPDATE eps SET telefono = '4449999' WHERE nombre = 'Sura EPS';

-- Cambiar el email de un usuario
UPDATE usuario SET email = 'carlos.new@mail.com' WHERE nombre = 'Carlos Ruiz';

-- Cambiar el municipio de un usuario (por ejemplo, mover a Juan Pérez a Medellín)
-- (suponiendo que Medellín tiene id=1)
UPDATE usuario SET municipio_id = 1 WHERE nombre = 'Juan Pérez';