FROM --platform=linux/amd64 gradle:8.10.2-jdk17 AS build
WORKDIR /workspace

COPY gradlew gradlew
COPY gradle gradle
COPY build.gradle settings.gradle ./
COPY src src

RUN chmod +x ./gradlew
RUN ./gradlew clean bootJar --no-daemon

FROM --platform=linux/amd64 eclipse-temurin:17-jre-jammy
WORKDIR /app

COPY --from=build /workspace/build/libs/hello-service-0.0.1-SNAPSHOT.jar /app/app.jar

EXPOSE 8080

ENTRYPOINT ["java","-jar","/app/app.jar"]
