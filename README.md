# Microservice System

For a visual documentation page, open https://per4ai.github.io/microservice-system/.

A Spring Boot microservice demo built with Java 21 and Spring Cloud. The system uses Eureka for service discovery, an API gateway for routing, PostgreSQL for customer data, and OpenFeign for service-to-service communication.

## Architecture

```mermaid
flowchart LR
    Client[Client] --> Gateway[API Gateway :8080]
    Gateway --> Customer[Customer Service :8081]
    Gateway --> Order[Order Service :8082]
    Gateway --> Eureka[Discovery Server :8761]
    Customer --> Eureka
    Order --> Eureka
    Customer --> Postgres[(PostgreSQL :5432)]
```

## Modules

| Module | Port | Responsibility |
| --- | ---: | --- |
| `discovery-server` | 8761 | Eureka service registry |
| `api-gateway` | 8080 | Load-balanced routing and aggregated Swagger UI |
| `customer-service` | 8081 | Customer CRUD, PostgreSQL persistence, and Flyway migrations |
| `order-service` | 8082 | Order demo endpoints and customer lookups through OpenFeign |
| `common-dto` | - | Shared customer DTO used between services |

## Technology

- Java 21
- Spring Boot 3.4
- Spring Cloud 2024
- Netflix Eureka
- Spring Cloud Gateway
- OpenFeign
- Spring Data JPA
- PostgreSQL 16
- Flyway
- SpringDoc OpenAPI / Swagger
- Maven
- Docker Compose

## Quick start with Docker

The repository includes Docker support and a `compose.yaml` file.

```bash
docker compose up --build
```

This starts all five services and PostgreSQL. Use `Ctrl+C` to stop the containers, or remove them with:

```bash
docker compose down
```

The following UIs and endpoints are available:

- API Gateway: http://localhost:8080
- Swagger UI: http://localhost:8080/swagger-ui.html
- Eureka dashboard: http://localhost:8761
- Customer Service: http://localhost:8081
- Order Service: http://localhost:8082
- PostgreSQL: `localhost:5432`

## API endpoints

The gateway prefixes customer routes with `/customer` and order routes with `/order`.

### Customer Service

| Method | Gateway URL | Description |
| --- | --- | --- |
| `GET` | `http://localhost:8080/customer/api/customers` | List all customers |
| `GET` | `http://localhost:8080/customer/api/customers/{id}` | Get a customer by ID |
| `POST` | `http://localhost:8080/customer/api/customers` | Create a customer |
| `GET` | `http://localhost:8080/customer/api/customers/hello` | Customer Service health-style greeting |

Create a customer:

```bash
curl -X POST http://localhost:8080/customer/api/customers \
  -H "Content-Type: application/json" \
  -d '{"name":"Ada Lovelace","email":"ada@example.com"}'
```

Get a customer:

```bash
curl http://localhost:8080/customer/api/customers/1
```

### Order Service

| Method | Gateway URL | Description |
| --- | --- | --- |
| `GET` | `http://localhost:8080/order/order-hello` | Call Customer Service and return customer names |
| `GET` | `http://localhost:8080/order/order-customer/{id}` | Get a customer through OpenFeign |

```bash
curl http://localhost:8080/order/order-hello
curl http://localhost:8080/order/order-customer/1
```

## Run locally with Maven

### Prerequisites

- JDK 21
- Maven, or the included Maven wrapper
- PostgreSQL 16, or Docker

Start PostgreSQL locally:

```bash
docker run --name microservice-postgres \
  -e POSTGRES_DB=customerdb \
  -e POSTGRES_USER=user \
  -e POSTGRES_PASSWORD=password \
  -p 5432:5432 \
  -d postgres:16-alpine
```

Run each application from the repository root in a separate terminal:

```bash
./mvnw spring-boot:run -pl discovery-server -am
./mvnw spring-boot:run -pl customer-service -am
./mvnw spring-boot:run -pl order-service -am
./mvnw spring-boot:run -pl api-gateway -am
```

Build the complete Maven reactor:

```bash
./mvnw clean package
```

## Database

The `customer-service` module connects to PostgreSQL using these defaults:

| Setting | Default |
| --- | --- |
| Database | `customerdb` |
| Username | `user` |
| Password | `password` |
| URL | `jdbc:postgresql://localhost:5432/customerdb` |

Environment variables override the local database settings:

- `SPRING_DATASOURCE_URL`
- `SPRING_DATASOURCE_USERNAME`
- `SPRING_DATASOURCE_PASSWORD`
- `EUREKA_CLIENT_SERVICEURL_DEFAULTZONE`

Flyway creates the `customers` table and inserts two demo customers at startup.
