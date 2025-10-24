FROM openjdk:17-jdk-slim

WORKDIR /app

COPY target/synthetic-data-generator-1.0.0.jar app.jar

EXPOSE 8089

CMD ["java", "-jar", "app.jar"]
