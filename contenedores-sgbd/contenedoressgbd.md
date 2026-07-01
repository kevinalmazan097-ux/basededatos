# Contenedores de Sistema Gestores de Bases de Datos 
![ImagenDocker](./img/Doker.PNG)

## Comandos Docker con Descripcion
| Columna 1 | Columna 2 |
| :--- | :--- |
| **docker --version** | _Verifica la version de docker_|
| **docker pull nombre_imagen** | _Descargar una imagen de Docker Hub_ [DockerHub]
(https://hub.docker.com/)|
| **docker imagenes** | _Visualisa las imagenes_ |
| **docker run** | _Crea un Contenedor_ |
| **docker ps** | _Visualiza todos los contenedores en ejecucion_ |
| **docker container ls** | _Visualiza todos los contenedores en ejecucion_ |
| **docker ps -a** | _Visualiza todos los contenedores en ejecucion y no en ejecucion_ |
| **docker container ls -a** | _Visualiza todos los contenedores en ejecucion y no en ejecucion_ |
| **docker stop nombre_contenedores o ID** | _Detiene un contenedor_ |
| **docker star nombre_contenedores o ID** | _Inicia un contenedor_ |
| **docker rm nombre_contenedores o ID** | _Elimina un contenedor que no esta en ejecucion_|
| **docker rm -f nombre_contenedores o ID** | _Elimina un contenedor que esta en ejecucion_|
| **docker volume ls** | _Lista los volumenes que tiene docker_|
| **docker volume create nombre-volumen** | _crea un volumen_|
| **docker volume rm nombre_volumen** | _Elimina un volumen_|


## Comando de contenedores de SGBD

Ddocker pull docker/getting-started

### Contenedor de tutorial de docker 

docker run -d --name tutorial-docker -p 80:80 docker/getting-started:latest
o
docker run -d --name tutorial-docker -p 80:80 d7933


### Contenedor de MariaDB sin volumen

docker run -d --name server-MariaDBG3 -p 3342:3306 -e MARIADB_ROOT_PASSWORD=12345 70385

### Contenedor de MariaDB con volumen

docker run -d --name server-MariaDBG3 \
-p 3342:3306 -e MARIADB_ROOT_PASSWORD=12345 \
-v vol-mariadbg3:/var/lib/mysql 70385

### Contenedor de Postgres con volumen

docker run -d --name server-postgresg3 \
-e POSTGRES_PASSWORD=123456 \
-p 5456:5432 -v vol-postgresg3:/var/lib/postgresql/data \
eba8d

### Contenedores de SQL server Con volumen
docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=P@ssw0rd" \
   -u 0 \
   -p 1451:1433 --name SQLServerG1 \
   -d -v vol.sqlserverg3:/var/opt/mssql/data \
   d01cc

