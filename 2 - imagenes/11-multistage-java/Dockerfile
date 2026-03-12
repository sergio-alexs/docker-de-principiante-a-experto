# Dockerfile para build multietapa de aplicación Java
FROM maven:3.5-alpine as builder

# copiar código fuente y compilar con Maven
COPY ./app /app
RUN cd /app && mvn package

# imagen final minimalista con JRE
FROM openjdk:8-alpine
COPY --from=builder /app/target/my-app-1.0-SNAPSHOT.jar /opt/app.jar

CMD java -jar /opt/app.jar
