# Conectarse a PostgreSQL
psql -U postgres

# Crear base de datos
CREATE DATABASE biblioteca_personal;

# Conectarse a la base de datos
\c biblioteca_personal

# Crear usuario
CREATE USER biblioteca_user WITH PASSWORD 'tu_contraseña';

# Otorgar permisos

GRANT ALL PRIVILEGES ON DATABASE biblioteca_personal TO biblioteca_user;

GRANT ALL PRIVILEGES ON SCHEMA public TO biblioteca_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO biblioteca_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO biblioteca_user;

# Crear tablas
\i biblioteca.sql

# Verificar
\dt
\d autores
\d libros
\d adquisiciones
\d paises

