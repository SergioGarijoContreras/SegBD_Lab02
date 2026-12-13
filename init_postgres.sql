CREATE TABLE IF NOT EXISTS usuarios (
    id    SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email  VARCHAR(100) NOT NULL
);

INSERT INTO usuarios (nombre, email) VALUES
    ('usuario1', 'usuario1@example.com'),
    ('usuario2', 'usuario2@example.com'),
    ('usuario3', 'usuario3@example.com');

CREATE ROLE appuser LOGIN PASSWORD 'Fuerte#2025';
GRANT CONNECT ON DATABASE postgres TO appuser;
GRANT USAGE ON SCHEMA public TO appuser;
GRANT SELECT,INSERT,UPDATE,DELETE ON ALL TABLES IN SCHEMA public TO appuser;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT,INSERT,UPDATE,DELETE ON TABLES TO appuser;
CREATE EXTENSION IF NOT EXISTS pgcrypto;
ALTER TABLE usuarios ADD COLUMN email_enc BYTEA;
UPDATE usuarios SET email_enc = pgp_sym_encrypt(email, 'Pass#Demo2025');
