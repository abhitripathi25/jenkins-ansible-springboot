# Base image
FROM openjdk:17-jdk-slim

# Set working directory
WORKDIR /app

# Copy jar into container
COPY target/demo-0.0.1-SNAPSHOT.jar app.jar

# Expose port (same as Spring Boot app)
EXPOSE 8282

# Run Spring Boot app
ENTRYPOINT ["java", "-jar", "app.jar"]

