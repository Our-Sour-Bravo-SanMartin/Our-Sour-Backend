-- DESTRUCTIVO: elimina TODA la información anterior de las 3 BD Our Sour.
-- Detener TODOS los microservicios antes de ejecutarlo.
DROP DATABASE IF EXISTS oursour_usuarios;
DROP DATABASE IF EXISTS oursour_recetas;
DROP DATABASE IF EXISTS oursour_comercial;
CREATE DATABASE oursour_usuarios CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE oursour_recetas CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE oursour_comercial CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
-- Hibernate crea las tablas al iniciar ms-usuarios, ms-recetas y ms-comercial.
