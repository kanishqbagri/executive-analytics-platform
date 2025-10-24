FROM openjdk:17-jdk-slim

WORKDIR /app

COPY target/intelligent-impact-analysis-1.0.0.jar app.jar

EXPOSE 8087

CMD ["java", "-jar", "app.jar"]
