FROM debian:trixie-slim AS build

# Instalar herramientas necesarias
RUN apt-get update && apt-get install -y wget unzip

# Descargar zip
RUN wget https://downloads.mysql.com/docs/world-db.zip -O world.zip

# Descomprimir
RUN unzip world.zip

# Copiar el .sql al directorio de inicialización de MySQL
RUN cp *.sql /docker-entrypoint-initdb.d/

FROM mysql:8.0