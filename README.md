# Garijo_Contreras_Sergio_SegBD_Lab02 — Hardening de Bases de Datos Relacionales (PostgreSQL y MySQL) con Python

**Autor:** Sergio Garijo Contreras

**Asignatura:** Seguridad en Bases de Datos, Blockchain y Big Data

Laboratorio reproducible de hardening de BBDD relacionales (Postgre y MySQL)
---

## Branches explicadas

- **`baseline-insecure`**: estado vulnerable de la configuración
- **`hardened`** (**default branch**): versión bastionada. `vulnerable.py` eliminado, sustituido por `seguro.py` con consultas parametrizadas. Puertos de DB cerrados, RBAC aplicado, TLS activo, logs activos, pgcrypto en `email_enc`. La única vía de interacción con las DBs es `seguro.py` ejecutado vía Docker.

## Software utilizado

Se ha realizado esta actividad en un sistema Arch Linux, enteramente mediante comandos CLI.

Los comandos y herramientas usadas han sido:

- `Docker compose`
- `Docker`
- `Python 3.11`
- `psql` / `mysql`
- `nmap`
- `openssl`
- `git`

---

# Branch `hardened` (default)

## Estructura de la rama `hardened`

```
SegBD_Lab02/
├── docker-compose.yml         
├── init_postgres.sql          
├── init_mysql.sql             
├── README.md
├── app/
│   ├── seguro.py              
│   └── requirements.txt       
└── certs/
    ├── server.crt              
    └── server.key
```

## Setup

### 1. Generar los certificados TLS

```bash
mkdir -p certs && cd certs
openssl req -x509 -nodes -newkey rsa:2048 -keyout server.key -out server.crt -days 365 -subj "/CN=localhost"
chmod 600 server.key
chmod 644 server.crt
cd ..
sudo chown 999:999 certs/server.key certs/server.crt
```

### 2. Levantar los servicios

```bash
git checkout hardened
docker compose down -v
docker compose up -d
```
