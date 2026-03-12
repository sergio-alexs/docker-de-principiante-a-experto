# Dockerfile para build multietapa combinado con fallocate
FROM maven:3.5-alpine as builder

# copiar y compilar la aplicación
COPY ./app /app
RUN cd /app && mvn package

# etapa final mínima con sólo el jar compilado
FROM openjdk:8-alpine
COPY --from=builder /app/target/my-app-1.0-SNAPSHOT.jar /opt/app.jar

CMD java -jar /opt/app.jar
