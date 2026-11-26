# helloworld

Proyecto Java con Spring Boot que expone una API REST de ejemplo tipo **Hello World**.
Incluye un endpoint simple para validar rápidamente que el servicio está operativo.

## Puerto

La aplicación corre en el puerto `8080`.

## Requisitos

- Java 21
- Maven

## Endpoint

- `GET http://localhost:8080/api/hello`

Respuesta esperada:

```text
Hello World
```

## Docker

Construir la imagen:

```bash
docker build -t helloworld .
```

Ejecutar el contenedor:

```bash
docker run -d --name helloworld --restart unless-stopped -p 8080:8080 helloworld
```
