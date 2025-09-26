Crear la base de datos con el nombre ejercicio

------------------------------------------------------------
crear tabla en la base de datos
------------------------------------------------------------
CREATE TABLE persona (
    PersonID int,
    LastName varchar(255),
    FirstName varchar(255),
    Address varchar(255),
    City varchar(255)
);

CREATE TABLE loguin (
    email varchar(255),
    password varchar(255)
);

ALTER TABLE persona MODIFY COLUMN PersonID INT AUTO_INCREMENT PRIMARY KEY;

------------------------------------------------------------
insertar datos en la tabla
------------------------------------------------------------
INSERT INTO persona (PersonID, LastName, FirstName, Address, City) 
VALUES (1, 'SERGIO', 'ALEJANDRO', 'CALLE 34 # 34-34', 'BOGOTA DC');

INSERT INTO loguin (email, password) VALUES ('servinfcolombia@gmail.com', 'admin');

-----------------------------------------------------------------
insercion multiple
-----------------------------------------------------------------
INSERT INTO persona (PersonID, LastName, FirstName, Address, City) VALUES (1, 'ANDRE', 'RICARDO', 'CALLE 33 # 3-36', 'CALI DE'), (2, 'NICOLAS', 'FERNANDO', 'CALLE 14 # 24-44', 'MEDELLIN'),(3, 'ANDRES', 'SEBASTIAN', 'CALLE 54 # 25-34', 'TUNJA'),(4, 'RICARDO', 'DAVID', 'CALLE 22 # 12-14', 'CARTAGENA');
---------------------------------------------------------------
consultar datos de la tabla
------------------------------------------------------------
SELECT * FROM persona;
---------------------------------------------------------------
borrar tabla
---------------------------------------------------------------
DROP TABLE persona;
---------------------------------------------------------------
borrar contenido de la tabla
---------------------------------------------------------------
TRUNCATE TABLE persona;

---------------------------------------------------------------
modificar tabla
---------------------------------------------------------------
ALTER TABLE persona
ADD Email varchar(255);

ALTER TABLE persona
DROP COLUMN Email;

ALTER TABLE persona RENAME nuva_persona;

ALTER TABLE persona
RENAME COLUMN City to Ciudad;

ALTER TABLE persona
MODIFY Address varchar(255);

mysql> REPLACE INTO persona VALUES (1, 'Old', '2014-08-20 18:47:00');


