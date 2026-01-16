FROM openjdk:17-jdk-slim

WORKDIR /app

# Copy Maven dependencies (for layer caching)
COPY pom.xml .
COPY src ./src

# Build the app
RUN apt-get update && apt-get install -y maven \
    && mvn clean package -DskipTests \
    && apt-get remove -y maven \
    && apt-get autoremove -y \
    && rm -rf /var/lib/apt/lists/*

EXPOSE 8080

CMD ["java", "-jar", "target/mobile-api-1.0.0.jar"]

