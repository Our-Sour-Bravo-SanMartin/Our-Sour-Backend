CREATE DATABASE IF NOT EXISTS oursour_usuarios CHARACTER SET utf8mb4;
CREATE DATABASE IF NOT EXISTS oursour_recetas CHARACTER SET utf8mb4;
CREATE DATABASE IF NOT EXISTS oursour_comercial CHARACTER SET utf8mb4;

GRANT ALL PRIVILEGES ON `oursour_recetas`.* TO 'oursour'@'%';
GRANT ALL PRIVILEGES ON `oursour_comercial`.* TO 'oursour'@'%';
