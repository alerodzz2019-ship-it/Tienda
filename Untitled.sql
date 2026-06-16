CREATE DATABASE tienda;

USE tienda;

CREATE TABLE productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    precio DECIMAL(10,2),
    stock INT
);

INSERT INTO productos(nombre, precio, stock)
VALUES
('Laptop Apple M4',850,10),
('Mouse Apple',25.50,50),
('Teclado numerico',75.99,20),
('Monitor Samsung',220,15),
('SSD 1TB',120,30);

