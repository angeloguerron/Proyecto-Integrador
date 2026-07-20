-- Sistema de Control Ambiental Puyo
DROP DATABASE IF EXISTS control_ambiental_puyo;
CREATE DATABASE control_ambiental_puyo CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE control_ambiental_puyo;
CREATE TABLE usuarios (
 id_usuario INT AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(100), apellido VARCHAR(100), correo VARCHAR(150) UNIQUE,
 contraseña VARCHAR(255), rol ENUM('Administrador','Operador','Investigador'),
 fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE estaciones (
 id_estacion INT AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(100), sector VARCHAR(100), direccion VARCHAR(200),
 latitud DECIMAL(10,6), longitud DECIMAL(10,6),
 estado ENUM('Activa','Inactiva') DEFAULT 'Activa'
);
CREATE TABLE sensores (
 id_sensor INT AUTO_INCREMENT PRIMARY KEY,
 id_estacion INT,
 tipo_sensor ENUM('Temperatura','Humedad','CO2','Calidad del Aire','Presión','Lluvia','Radiación Solar'),
 codigo VARCHAR(50), unidad VARCHAR(20),
 estado ENUM('Activo','Inactivo','Mantenimiento') DEFAULT 'Activo',
 FOREIGN KEY(id_estacion) REFERENCES estaciones(id_estacion)
);
CREATE TABLE mediciones (
 id_medicion BIGINT AUTO_INCREMENT PRIMARY KEY,
 id_sensor INT, valor DECIMAL(10,2),
 fecha_hora DATETIME DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(id_sensor) REFERENCES sensores(id_sensor)
);
CREATE TABLE alertas (
 id_alerta INT AUTO_INCREMENT PRIMARY KEY,
 id_sensor INT,tipo_alerta VARCHAR(100),descripcion TEXT,
 nivel ENUM('Baja','Media','Alta','Crítica'),
 fecha DATETIME DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(id_sensor) REFERENCES sensores(id_sensor)
);
CREATE TABLE mantenimiento (
 id_mantenimiento INT AUTO_INCREMENT PRIMARY KEY,
 id_sensor INT,responsable VARCHAR(100),descripcion TEXT,fecha DATE,
 FOREIGN KEY(id_sensor) REFERENCES sensores(id_sensor)
);
CREATE TABLE reportes (
 id_reporte INT AUTO_INCREMENT PRIMARY KEY,
 titulo VARCHAR(150),descripcion TEXT,fecha DATE,elaborado_por INT,
 FOREIGN KEY(elaborado_por) REFERENCES usuarios(id_usuario)
);
INSERT INTO usuarios(nombre,apellido,correo,contraseña,rol) VALUES
('Carlos','Ramírez','admin@puyo.gob.ec','123456','Administrador'),
('María','López','operador@puyo.gob.ec','123456','Operador'),
('Juan','Torres','investigador@puyo.gob.ec','123456','Investigador');
