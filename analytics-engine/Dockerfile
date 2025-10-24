FROM openjdk:17-jdk-slim

WORKDIR /app

COPY target/analytics-engine-1.0.0.jar app.jar

EXPOSE 8088

CMD ["java", "-jar", "app.jar"]
