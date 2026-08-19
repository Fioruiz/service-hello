# hello-service

Microservicio en **Java 21 + Spring Boot 3.3.4 + Gradle** con un único endpoint `/hello` que devuelve un saludo.

## Endpoint

```
GET /hello
GET /hello?name=Fiorela
```

- Sin parámetro: `¡Hola, Mundo!`
- Con parámetro `name`: `¡Hola, Fiorela!`

## Requisitos

- JDK 21
- Gradle 8.x (no se incluye el wrapper `gradlew` porque este entorno de generación no tuvo acceso a internet; genera el tuyo con `gradle wrapper` la primera vez que abras el proyecto con conexión a internet)

## Ejecutar en local

```bash
gradle bootRun
```

El servicio queda disponible en `http://localhost:8080/hello`.

## Compilar / testear

```bash
gradle build
```

Esto compila el proyecto y ejecuta los tests en `src/test/java/com/example/hello/HelloControllerTest.java`.

## Estructura

```
hello-service/
├── build.gradle
├── settings.gradle
├── src
│   ├── main
│   │   ├── java/com/example/hello/HelloApplication.java
│   │   ├── java/com/example/hello/HelloController.java
│   │   └── resources/application.properties
│   └── test
│       └── java/com/example/hello/HelloControllerTest.java
└── README.md
```


