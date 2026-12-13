USE tienda;

CREATE TABLE IF NOT EXISTS usuarios (
    id     INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email  VARCHAR(100) NOT NULL
);

INSERT INTO usuarios (nombre, email) VALUES
    ('usuario1', 'usuario1@example.com'),
    ('usuario2', 'usuario2@example.com'),
    ('usuario3', 'usuario3@example.com');

CREATE USER 'app'@'%' IDENTIFIED BY 'Fuerte#2025';
GRANT SELECT,INSERT,UPDATE,DELETE ON tienda.* TO 'app'@'%';
