# Our Sour Backend

Backend de la aplicación móvil Our Sour, desarrollado con Java y Spring Boot.
Utiliza tres microservicios y MySQL en Docker.

## Requisitos

- JDK 21 o compatible con el proyecto.
- Docker Desktop iniciado.
- PowerShell.
- Conexión a Internet para descargar dependencias.

Se incluyen los wrappers de Maven; no es necesario instalar Maven aparte.

## Servicios

| Servicio | Puerto | Base de datos |
| --- | --- | --- |
| ms-usuarios | 8081 | oursour_usuarios |
| ms-recetas | 8082 | oursour_recetas |
| ms-comercial | 8083 | oursour_comercial |
| api-gateway | 8080 | No utiliza base de datos |

Android se conecta directamente a los tres microservicios.
El gateway no es necesario para ejecutar el flujo actual de la aplicación.

## Preparar MySQL

Abre PowerShell en la raíz del backend, donde está compose.yaml.

Copia la plantilla:

```powershell
Copy-Item .env.example .env
```

Edita .env y completa dos contraseñas locales distintas:

```dotenv
OURSOUR_MYSQL_ROOT_PASSWORD=
OURSOUR_MYSQL_PASSWORD=
```

No compartas el archivo .env ni lo incluyas en Git.

Valida e inicia MySQL:

```powershell
docker compose config --quiet
docker compose up -d mysql
docker compose logs --tail=30 mysql
```

Espera a que aparezca “ready for connections”.

El contenedor publica MySQL en localhost:3306. Ese puerto debe estar libre.

Las contraseñas de .env se aplican al inicializar un volumen nuevo.
Cambiar .env no cambia las contraseñas de una base ya inicializada.

## Restaurar los datos de demostración

El archivo oursour_respaldo.sql contiene la estructura y los datos
exportados durante el desarrollo, incluidos usuarios con contraseñas
hasheadas, recetas, ingredientes, productos, carritos y pedidos.

Realiza esta restauración en una instalación nueva de demostración,
antes de iniciar los microservicios. Puede reemplazar tablas y datos
existentes; no la ejecutes sobre una instalación con información
que necesites conservar.

Desde la raíz del backend:

```powershell
docker cp .\oursour_respaldo.sql oursour-mysql-1:/tmp/oursour_respaldo.sql

docker compose exec mysql mysql -u root -p
```

Ingresa la contraseña root de MySQL. Dentro de la consola MySQL ejecuta:

```sql
SOURCE /tmp/oursour_respaldo.sql;
SHOW DATABASES;
EXIT;
```

Deben existir estas bases:

- oursour_usuarios
- oursour_recetas
- oursour_comercial

El respaldo no permite conocer las contraseñas originales de los usuarios.
Las credenciales vigentes de las cuentas de demostración se entregan
por separado.

También se pueden registrar clientes nuevos desde la aplicación.
El registro público no crea administradores.

## Preparar la clave JWT

Los tres microservicios necesitan la misma clave JWT_SECRET.

En este procedimiento para Windows se guarda una clave en las variables
de entorno del usuario. Si ya existe, se conserva.

Ejecuta una vez en PowerShell:

```powershell
$claveJwt = [Environment]::GetEnvironmentVariable('JWT_SECRET', 'User')

if ([string]::IsNullOrWhiteSpace($claveJwt)) {
    $bytesJwt = New-Object byte[] 32
    $generador = [System.Security.Cryptography.RandomNumberGenerator]::Create()
    $generador.GetBytes($bytesJwt)
    $generador.Dispose()

    $claveJwt = [Convert]::ToBase64String($bytesJwt)

    [Environment]::SetEnvironmentVariable(
        'JWT_SECRET',
        $claveJwt,
        'User'
    )
}
```

No incluyas esta clave en el código ni en capturas de pantalla.
No cambies la clave entre servicios: los tokens deben poder validarse
con la misma configuración.

## Iniciar los microservicios

Abre una terminal PowerShell independiente dentro de cada carpeta:

- ms-usuarios
- ms-recetas
- ms-comercial

En cada terminal ejecuta el siguiente bloque:

```powershell
$env:SPRING_DATASOURCE_USERNAME = 'root'

$claveMysql = Read-Host 'Contraseña root de MySQL' -AsSecureString
$env:SPRING_DATASOURCE_PASSWORD = [System.Net.NetworkCredential]::new('', $claveMysql).Password

$env:JWT_SECRET = [Environment]::GetEnvironmentVariable('JWT_SECRET', 'User')

.\mvnw.cmd spring-boot:run
```

Introduce la contraseña root vigente de MySQL.

Este procedimiento utiliza root para reproducir el entorno local
de demostración. Las credenciales se suministran mediante variables
de entorno, no mediante contraseñas escritas en application.properties.

El archivo .env configura Docker Compose; no configura automáticamente
los procesos Java ejecutados desde estas terminales.

Mantén abiertas las terminales mientras utilizas la aplicación.
Espera el mensaje “Started” en cada servicio.

Si necesitas recompilar desde cero:

```powershell
.\mvnw.cmd clean spring-boot:run
```

## Conexión con Android

La configuración actual de Android utiliza:

| Servicio | Dirección desde el emulador |
| --- | --- |
| Usuarios | http://10.0.2.2:8081/ |
| Recetas | http://10.0.2.2:8082/ |
| Comercial | http://10.0.2.2:8083/ |

10.0.2.2 permite al emulador acceder al PC donde se ejecuta.
Por eso, para esta entrega, el backend debe ejecutarse en el mismo PC
que el emulador.

El proyecto móvil está configurado para Android 16, API 36.

El APK contiene la aplicación móvil. MySQL y los microservicios
se ejecutan aparte.

## Funciones implementadas

- Registro e inicio de sesión mediante JWT.
- Consulta y actualización del perfil.
- Cambio de contraseña validando la contraseña actual.
- Catálogo de categorías, recetas e ingredientes.
- Ingredientes personales por usuario.
- Recomendaciones según ingredientes disponibles.
- Registro y consulta de vistas de recetas.
- Productos y asociaciones entre recetas y productos.
- Carrito por usuario.
- Confirmación de pedidos y actualización del stock.
- Consulta de pedidos propios.

La confirmación de pedidos no utiliza una pasarela de pagos.

Favoritos e historial de búsquedas se gestionan en Android mediante Room.
No forman parte de las bases MySQL de este backend.

Las pruebas funcionales pendientes se describen en el documento
OUR_SOUR_Pruebas_Pendientes.md. Que un servicio inicie no significa
que todas sus funciones hayan sido verificadas.

## Detener y volver a iniciar

Detén cada microservicio con Ctrl+C en su terminal.

Para detener MySQL conservando el contenedor y sus datos:

```powershell
docker compose stop mysql
```

Para volver a iniciarlo:

```powershell
docker compose up -d mysql
```

Los datos de MySQL permanecen en el volumen Docker.

No utilices docker compose down -v para un reinicio normal:
esa opción elimina los volúmenes administrados por Compose.

## Cambio de ubicación de la carpeta

Si mueves o renombras la carpeta del backend, comprueba que
mysql/01-bases.sql siga siendo un archivo.

Desde la nueva ubicación ejecuta:

```powershell
docker compose up -d --force-recreate mysql
```

Mantén el nombre de proyecto oursour definido en compose.yaml
para reutilizar el mismo volumen.

## Archivos de entrega

Incluye:

- Código fuente de los servicios y del gateway.
- Wrappers y archivos pom.xml.
- compose.yaml y carpeta mysql.
- .env.example.
- oursour_respaldo.sql.
- Este README.

Excluye:

- .env con contraseñas reales.
- Carpetas target.
- Tokens y claves JWT.
- Archivos del IDE con credenciales locales.

.gitignore no excluye archivos de un ZIP creado manualmente.
Revisa su contenido antes de entregar.