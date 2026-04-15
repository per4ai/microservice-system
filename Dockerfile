# --- Build Stage ---
FROM maven:3.9.6-eclipse-temurin-21-alpine AS build
WORKDIR /app
# Copy the parent pom
COPY pom.xml .
# Copy all module poms
COPY discovery-server/pom.xml discovery-server/
COPY api-gateway/pom.xml api-gateway/
COPY customer-service/pom.xml customer-service/
COPY order-service/pom.xml order-service/
COPY common-dto/pom.xml common-dto/

# Copy all source code
COPY discovery-server/src discovery-server/src
COPY api-gateway/src api-gateway/src
COPY customer-service/src customer-service/src
COPY order-service/src order-service/src
COPY common-dto/src common-dto/src

# Build the entire project once
RUN mvn clean install -DskipTests

# --- Discovery Server Stage ---
FROM eclipse-temurin:21-jre-alpine AS discovery-server
WORKDIR /app
COPY --from=build /app/discovery-server/target/*.jar app.jar
EXPOSE 8761
ENTRYPOINT ["java", "-jar", "app.jar"]

# --- API Gateway Stage ---
FROM eclipse-temurin:21-jre-alpine AS api-gateway
WORKDIR /app
COPY --from=build /app/api-gateway/target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]

# --- Customer Service Stage ---
FROM eclipse-temurin:21-jre-alpine AS customer-service
WORKDIR /app
COPY --from=build /app/customer-service/target/*.jar app.jar
EXPOSE 8081
ENTRYPOINT ["java", "-jar", "app.jar"]

# --- Order Service Stage ---
FROM eclipse-temurin:21-jre-alpine AS order-service
WORKDIR /app
COPY --from=build /app/order-service/target/*.jar app.jar
EXPOSE 8082
ENTRYPOINT ["java", "-jar", "app.jar"]
