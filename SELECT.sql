-- Ver todos los usuarios
SELECT * FROM usuario;

-- Ver solo nombre y email de los usuarios
SELECT nombre, email FROM usuario;

-- Ver todos los municipios
SELECT * FROM municipio;

-- Ver todos los departamentos de Colombia
SELECT d.nombre AS departamento
FROM departamento d
JOIN pais p ON d.pais_id = p.id
WHERE p.nombre = 'Colombia';

-- Ver usuarios con su municipio y EPS
SELECT u.nombre, u.email, m.nombre AS municipio, e.nombre AS eps
FROM usuario u
JOIN municipio m ON u.municipio_id = m.id
JOIN eps e ON u.eps_id = e.id;