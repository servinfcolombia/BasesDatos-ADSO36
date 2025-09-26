-- 4. Insertar datos normalizados

-- Insertar país
INSERT INTO pais (nombre) VALUES ('Colombia');

-- Insertar departamentos
INSERT INTO departamento (nombre, pais_id) VALUES
('Antioquia', 1),
('Cundinamarca', 1);

-- Insertar municipios
INSERT INTO municipio (nombre, departamento_id) VALUES
('Medellín', 1),
('Envigado', 1),
('Bogotá', 2);

-- Insertar EPS
INSERT INTO eps (nombre, telefono) VALUES
('Sura EPS', '4441234'),
('Nueva EPS', '5556789');

-- Insertar usuarios
INSERT INTO usuario (id, nombre, email, municipio_id, eps_id) VALUES
(1, 'Ana Pérez', 'ana@mail.com', 1, 1),
(2, 'Carlos Ruiz', 'carlos@mail.com', 2, 1),
(3, 'Laura Gómez', 'laura@mail.com', 3, 2);