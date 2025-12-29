# HealthConnect Backend

## Prerequisites

- Java 21
- Maven 3.8+
- PostgreSQL 14+
- Redis 7+
- Elasticsearch 8+
- AWS Account (for S3 storage)

## Setup Instructions

### 1. Clone the repository

```bash
git clone <repository-url>
cd healthconnect
```

### 2. Configure Environment Variables

Copy the `.env.example` file to `.env`:

```bash
cp .env.example .env
```

Edit `.env` and update the following values:

#### Database Configuration
- `DB_URL`: PostgreSQL connection URL
- `DB_USERNAME`: Database username
- `DB_PASSWORD`: Database password

#### Redis Configuration
- `REDIS_HOST`: Redis server host
- `REDIS_PORT`: Redis server port
- `REDIS_PASSWORD`: Redis password (if required)

#### Elasticsearch Configuration
- `ELASTICSEARCH_URIS`: Elasticsearch server URLs
- `ELASTICSEARCH_USERNAME`: Elasticsearch username (if required)
- `ELASTICSEARCH_PASSWORD`: Elasticsearch password (if required)

#### JWT Configuration
Generate a secure secret key:
```bash
openssl rand -base64 64
```
Update `JWT_SECRET` with the generated key.

#### AWS S3 Configuration
- `AWS_ACCESS_KEY_ID`: Your AWS access key
- `AWS_SECRET_ACCESS_KEY`: Your AWS secret key
- `AWS_S3_BUCKET_NAME`: S3 bucket name
- `AWS_REGION`: AWS region

### 3. Install Dependencies

```bash
mvn clean install
```

### 4. Run the Application

```bash
mvn spring-boot:run
```

The application will start on `http://localhost:8080`

## API Documentation

Once the application is running, you can access:

- Swagger UI: http://localhost:8080/swagger-ui.html
- API Docs: http://localhost:8080/api-docs

## Technology Stack

### Core Framework
- Spring Boot 4.0.1
- Java 21

### Spring Modules
- Spring Web
- Spring Data JPA
- Spring Security
- Spring Data Redis
- Spring Data Elasticsearch
- Spring WebSocket
- Spring Validation

### Database
- PostgreSQL (Primary Database)
- Redis (Caching & Session Management)
- Elasticsearch (Search Engine)

### Security & Authentication
- JWT (JSON Web Tokens)
- Spring Security

### Cloud Storage
- AWS S3

### Development Tools
- Lombok (Reduce boilerplate code)
- MapStruct (Object mapping)
- OpenAPI/Swagger (API Documentation)

### Additional Libraries
- dotenv-java (Environment variable management)

## Project Structure

```
src/
├── main/
│   ├── java/
│   │   └── vn/healthconnect/be/
│   │       ├── config/           # Configuration classes
│   │       ├── controller/       # REST controllers
│   │       ├── service/          # Business logic
│   │       ├── repository/       # Data access layer
│   │       ├── model/            # Entity classes
│   │       ├── dto/              # Data Transfer Objects
│   │       ├── mapper/           # MapStruct mappers
│   │       ├── security/         # Security configuration
│   │       └── util/             # Utility classes
│   └── resources/
│       ├── application.properties
│       └── META-INF/
│           └── spring.factories
└── test/
    └── java/
        └── vn/healthconnect/be/
            └── # Test classes
```

## Environment Variables

All configuration is done through environment variables defined in the `.env` file. See `.env.example` for all available options.

### Important Notes

1. **Never commit the `.env` file** to version control - it contains sensitive information
2. **Generate a strong JWT secret** for production environments
3. **Use different configurations** for development, staging, and production
4. **Secure your database** with strong passwords
5. **Enable SSL/TLS** in production

## Development

### Build the project

```bash
mvn clean package
```

### Run tests

```bash
mvn test
```

### Run with specific profile

```bash
mvn spring-boot:run -Dspring-boot.run.profiles=dev
```

## Docker Support

The project includes Docker Compose support for local development. Make sure you have Docker and Docker Compose installed.

## Troubleshooting

### Issue: Application fails to start

1. Check that all required services (PostgreSQL, Redis, Elasticsearch) are running
2. Verify environment variables in `.env` file
3. Check application logs for specific errors

### Issue: Database connection error

1. Verify PostgreSQL is running: `pg_isready`
2. Check database credentials in `.env`
3. Ensure database exists: `CREATE DATABASE healthconnect;`

### Issue: Redis connection error

1. Verify Redis is running: `redis-cli ping`
2. Check Redis host and port in `.env`

## License

[Add your license information here]

## Contact

[Add contact information here]

