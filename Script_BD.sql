use railway;

CREATE TABLE usuario(
ID SMALLINT PRIMARY KEY AUTO_INCREMENT,
NOMBRE VARCHAR(255) NOT NULL,
CORREO VARCHAR(255) NOT NULL,
TELEFONO BIGINT NOT NULL, 
EDAD SMALLINT,
CHECK(EDAD >= 18 and EDAD < 90)
);

insert into usuario (nombre,correo,telefono,edad) values ('Vicente Fernandez','vicentef@gmail.com',3151111111,50);

#Prueba de procedimiento almacenado

DELIMITER $$
CREATE PROCEDURE registro(
    IN nombre VARCHAR(255),
    IN correo VARCHAR(255),
    IN telefono BIGINT,
    IN edad SMALLINT
)
BEGIN
    INSERT INTO usuario (NOMBRE, CORREO, TELEFONO, EDAD)
    VALUES (nombre, correo, telefono, edad);
END$$
DELIMITER ;

call registro ('Eva Peron','evap@gmail.com',3152222222,30);
call registro ('Andres Parra','andresp@gmail.com',3153333333,40);