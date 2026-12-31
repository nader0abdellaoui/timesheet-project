# Le projet est compile pour Java 8 (java.version = 1.8 dans pom.xml)
FROM eclipse-temurin:8-jre-alpine
WORKDIR /app
COPY target/timesheet-devops-1.0.jar app.jar
# server.port dans application.properties
EXPOSE 8082
ENTRYPOINT ["java", "-jar", "app.jar"]
