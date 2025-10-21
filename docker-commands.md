# 🐳 Comandos de Docker

## 📦 Imágenes

```bash
# Listar imágenes locales
docker images
docker image ls

# Descargar una imagen
docker pull nombre-imagen:tag
docker pull postgres:15

# Construir imagen desde Dockerfile
docker build -t nombre-imagen:tag .

# Construir sin usar caché
docker build --no-cache -t nombre-imagen:tag .

# Eliminar una imagen
docker rmi nombre-imagen:tag

# Eliminar imágenes no utilizadas
docker image prune

# Eliminar todas las imágenes no usadas
docker image prune -a

# Ver historial de una imagen
docker history nombre-imagen

# Inspeccionar una imagen
docker image inspect nombre-imagen
```

## 📦 Contenedores

```bash
# Listar contenedores en ejecución
docker ps

# Listar todos los contenedores (incluidos detenidos)
docker ps -a

# Crear y ejecutar un contenedor
docker run nombre-imagen

# Ejecutar contenedor con nombre personalizado
docker run --name mi-contenedor nombre-imagen

# Ejecutar en modo detached (segundo plano)
docker run -d nombre-imagen

# Ejecutar con mapeo de puertos
docker run -p 3000:3000 nombre-imagen

# Ejecutar con variables de entorno
docker run -e DATABASE_URL=postgres://... nombre-imagen

# Ejecutar con volumen montado
docker run -v $(pwd):/app nombre-imagen

# Ejecutar de forma interactiva con terminal
docker run -it nombre-imagen bash

# Detener un contenedor
docker stop id-contenedor
docker stop nombre-contenedor

# Iniciar un contenedor detenido
docker start id-contenedor

# Reiniciar un contenedor
docker restart id-contenedor

# Eliminar un contenedor
docker rm id-contenedor

# Eliminar un contenedor en ejecución (forzado)
docker rm -f id-contenedor

# Eliminar todos los contenedores detenidos
docker container prune

# Ver logs de un contenedor
docker logs id-contenedor

# Ver logs en tiempo real
docker logs -f id-contenedor

# Ver últimas N líneas de logs
docker logs --tail 100 id-contenedor

# Ejecutar comando en contenedor en ejecución
docker exec id-contenedor comando

# Abrir shell en contenedor en ejecución
docker exec -it id-contenedor bash
docker exec -it id-contenedor sh

# Ver procesos de un contenedor
docker top id-contenedor

# Ver estadísticas de recursos
docker stats

# Inspeccionar un contenedor
docker inspect id-contenedor

# Copiar archivo desde contenedor
docker cp id-contenedor:/path/archivo.txt ./

# Copiar archivo hacia contenedor
docker cp ./archivo.txt id-contenedor:/path/
```

## 🏗️ Docker Compose

```bash
# Iniciar servicios (construye si es necesario)
docker-compose up

# Iniciar en modo detached
docker-compose up -d

# Iniciar y forzar reconstrucción
docker-compose up --build

# Detener servicios
docker-compose down

# Detener y eliminar volúmenes
docker-compose down -v

# Ver logs de todos los servicios
docker-compose logs

# Ver logs de un servicio específico
docker-compose logs nombre-servicio

# Ver logs en tiempo real
docker-compose logs -f

# Listar servicios en ejecución
docker-compose ps

# Ejecutar comando en un servicio
docker-compose exec nombre-servicio comando

# Abrir shell en un servicio
docker-compose exec nombre-servicio bash

# Construir servicios sin iniciarlos
docker-compose build

# Construir un servicio específico
docker-compose build nombre-servicio

# Escalar un servicio
docker-compose up -d --scale web=3

# Reiniciar servicios
docker-compose restart

# Pausar servicios
docker-compose pause

# Reanudar servicios pausados
docker-compose unpause

# Ver configuración final
docker-compose config

# Validar configuración
docker-compose config --quiet
```

## 🌐 Redes

```bash
# Listar redes
docker network ls

# Crear una red
docker network create nombre-red

# Inspeccionar una red
docker network inspect nombre-red

# Conectar contenedor a red
docker network connect nombre-red id-contenedor

# Desconectar contenedor de red
docker network disconnect nombre-red id-contenedor

# Eliminar una red
docker network rm nombre-red

# Eliminar redes no utilizadas
docker network prune
```

## 💾 Volúmenes

```bash
# Listar volúmenes
docker volume ls

# Crear un volumen
docker volume create nombre-volumen

# Inspeccionar un volumen
docker volume inspect nombre-volumen

# Eliminar un volumen
docker volume rm nombre-volumen

# Eliminar volúmenes no utilizados
docker volume prune

# Usar volumen con contenedor
docker run -v nombre-volumen:/path nombre-imagen
```

## 🧹 Limpieza General

```bash
# Eliminar contenedores, redes, imágenes y volúmenes no usados
docker system prune

# Incluir volúmenes en la limpieza
docker system prune -a --volumes

# Ver uso de espacio en disco
docker system df

# Ver información detallada del sistema
docker info
```

## 📝 Dockerfile Común para Rails

```dockerfile
# Ejemplo básico de Dockerfile para Rails
FROM ruby:3.2

# Instalar dependencias del sistema
RUN apt-get update -qq && apt-get install -y nodejs postgresql-client

# Establecer directorio de trabajo
WORKDIR /app

# Copiar Gemfile
COPY Gemfile Gemfile.lock ./

# Instalar gemas
RUN bundle install

# Copiar el resto de la aplicación
COPY . .

# Exponer puerto
EXPOSE 3000

# Comando por defecto
CMD ["rails", "server", "-b", "0.0.0.0"]
```

## 📝 docker-compose.yml Común para Rails

```yaml
version: '3.8'

services:
  db:
    image: postgres:15
    volumes:
      - postgres_data:/var/lib/postgresql/data
    environment:
      POSTGRES_PASSWORD: password
    ports:
      - "5432:5432"

  web:
    build: .
    command: bash -c "rm -f tmp/pids/server.pid && bundle exec rails s -b 0.0.0.0"
    volumes:
      - .:/app
    ports:
      - "3000:3000"
    depends_on:
      - db
    environment:
      DATABASE_URL: postgres://postgres:password@db:5432/app_development

volumes:
  postgres_data:
```

## 🚀 Flujo Típico de Desarrollo con Rails

```bash
# 1. Construir y levantar servicios
docker-compose up --build

# 2. Crear base de datos (en otra terminal)
docker-compose exec web rails db:create

# 3. Ejecutar migraciones
docker-compose exec web rails db:migrate

# 4. Cargar datos de semilla
docker-compose exec web rails db:seed

# 5. Abrir consola de Rails
docker-compose exec web rails console

# 6. Ejecutar tests
docker-compose exec web rails test

# 7. Ver logs
docker-compose logs -f web

# 8. Detener todo
docker-compose down
```

## 🔍 Debugging

```bash
# Ver qué está usando espacio
docker system df

# Ver detalles de un contenedor
docker inspect id-contenedor | less

# Ver variables de entorno de un contenedor
docker exec id-contenedor env

# Verificar conectividad de red entre contenedores
docker exec contenedor1 ping contenedor2

# Ver procesos en todos los contenedores
docker-compose top
```

## 💡 Tips Útiles

- Usa `docker-compose up -d` para trabajar con la terminal libre
- `docker-compose logs -f` es útil para debugging en tiempo real
- Usa `.dockerignore` para excluir archivos innecesarios de la imagen
- Los volúmenes preservan datos entre reinicios de contenedores
- `docker system prune` libera mucho espacio pero elimina todo lo no usado
- Nombra tus contenedores con `--name` para referirlos fácilmente
- Usa `docker-compose exec` en lugar de `docker exec` cuando uses compose
- Siempre elimina `tmp/pids/server.pid` antes de iniciar Rails en Docker