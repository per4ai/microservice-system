# Build stage
FROM maven:3.9.6-eclipse-temurin-21-alpine AS build
WORKDIR /app
COPY pom.xml .
COPY discovery-server/pom.xml discovery-server/
# We need the common-dto to build most services
COPY common-dto/pom.xml common-dto/
COPY common-dto/src common-dto/src
COPY discovery-server/src discovery-server/src
RUN mvn install -DskipTests

# Run stage
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY --from=build /app/discovery-server/target/*.jar app.jar
EXPOSE 8761
ENTRYPOINT ["java", "-jar", "app.jar"]
