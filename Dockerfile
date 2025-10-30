# Use an official OpenJDK image as the base
FROM openjdk:17-jdk-slim

# Set working directory inside container
WORKDIR /app

# Copy the JAR file into the container
# (Make sure you build your Spring Boot JAR first using: mvn clean package or ./gradlew bootJar)
COPY target/bookStore-0.0.1-SNAPSHOT.jar app.jar

# Expose the port your Spring Boot app runs on
EXPOSE 8087

# Set environment variables (optional, overrides application.properties if needed)
ENV SPRING_DATASOURCE_URL=jdbc:mysql://host.docker.internal:3306/book?serverTimezone=UTC
ENV SPRING_DATASOURCE_USERNAME=root
ENV SPRING_DATASOURCE_PASSWORD=Adwaithb@5
ENV SPRING_JPA_HIBERNATE_DDL_AUTO=update
ENV SERVER_PORT=8087

# Run the JAR file
ENTRYPOINT ["java", "-jar", "app.jar"]
