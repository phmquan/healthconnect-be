# Quick Start Guide - HealthConnect Backend

## 🚀 Quick Setup (5 minutes)

### Step 1: Start Required Services

Using Docker Compose (Recommended):

```bash
docker-compose up -d
```

This will start:
- PostgreSQL on port 5432
- Redis on port 6379
- Elasticsearch on port 9200

### Step 2: Configure Environment

```bash
# Copy the environment template
cp .env.example .env
```

For local development with Docker Compose, the default values in `.env` should work as-is.

**⚠️ Important:** Generate a secure JWT secret:
```bash
# Windows (PowerShell)
[Convert]::ToBase64String([System.Security.Cryptography.RandomNumberGenerator]::GetBytes(64))

# Or use an online generator
# Copy the result and update JWT_SECRET in .env
```

### Step 3: Build and Run

```bash
# Build the project
.\mvnw.cmd clean install

# Run the application
.\mvnw.cmd spring-boot:run
```

### Step 4: Verify Installation

Open your browser and navigate to:
- **Application:** http://localhost:8080
- **Swagger UI:** http://localhost:8080/swagger-ui.html
- **API Docs:** http://localhost:8080/api-docs

You should see the Swagger documentation page.

## 🔧 Verify Services

### Check PostgreSQL
```bash
docker exec -it healthconnect-postgres psql -U postgres -d healthconnect -c "\dt"
```

### Check Redis
```bash
docker exec -it healthconnect-redis redis-cli ping
# Expected output: PONG
```

### Check Elasticsearch
```bash
curl http://localhost:9200/_cluster/health
# Should return cluster health status
```

## 🛑 Stop Services

```bash
# Stop all Docker services
docker-compose down

# Stop and remove volumes (⚠️ This will delete all data)
docker-compose down -v
```

## 📦 Project Structure Overview

```
healthconnect/
├── src/
│   ├── main/
│   │   ├── java/vn/healthconnect/be/
│   │   │   ├── config/              # Configuration classes
│   │   │   │   └── DotenvConfig.java
│   │   │   └── HealthconnectApplication.java
│   │   └── resources/
│   │       ├── application.properties
│   │       └── META-INF/
│   │           └── spring.factories
│   └── test/
├── .env                    # Your local environment variables (DO NOT COMMIT)
├── .env.example           # Environment variables template
├── compose.yaml           # Docker Compose configuration
├── pom.xml               # Maven dependencies
└── README.md             # Detailed documentation
```

## 🔐 Security Checklist

- [ ] Update JWT_SECRET with a strong random key
- [ ] Change default database password
- [ ] Update AWS credentials (if using S3)
- [ ] Review CORS settings
- [ ] Never commit .env file

## 🧪 Testing the Setup

### Test Database Connection

Create a simple REST controller to test database connectivity:

```java
@RestController
@RequestMapping("/api/health")
public class HealthController {
    
    @GetMapping("/db")
    public String testDb() {
        return "Database connected!";
    }
}
```

### Test Redis Connection

```java
@RestController
@RequestMapping("/api/health")
public class HealthController {
    
    @Autowired
    private RedisTemplate<String, String> redisTemplate;
    
    @GetMapping("/redis")
    public String testRedis() {
        redisTemplate.opsForValue().set("test", "working");
        return redisTemplate.opsForValue().get("test");
    }
}
```

## 📝 Common Commands

### Maven Commands
```bash
# Clean build
.\mvnw.cmd clean install

# Run tests
.\mvnw.cmd test

# Package without tests
.\mvnw.cmd package -DskipTests

# Run application
.\mvnw.cmd spring-boot:run

# View dependency tree
.\mvnw.cmd dependency:tree
```

### Docker Commands
```bash
# Start services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop services
docker-compose down

# Restart a specific service
docker-compose restart postgres

# Check service status
docker-compose ps
```

## 🐛 Troubleshooting

### Port Already in Use
If ports 8080, 5432, 6379, or 9200 are already in use:

1. **Check running processes:**
   ```bash
   netstat -ano | findstr :8080
   ```

2. **Stop the process or change port in .env:**
   ```
   SERVER_PORT=8081
   ```

### Docker Services Not Starting
```bash
# Check Docker status
docker ps

# View service logs
docker-compose logs postgres
docker-compose logs redis
docker-compose logs elasticsearch

# Restart services
docker-compose restart
```

### Application Fails to Start
1. Check `.env` file exists and is properly configured
2. Verify all Docker services are running
3. Check application logs for specific errors
4. Ensure Java 21 is installed: `java -version`

### Dependencies Not Downloading
```bash
# Force update dependencies
.\mvnw.cmd clean install -U

# Clear Maven cache if needed
rmdir /s /q %USERPROFILE%\.m2\repository
```

## 📚 Next Steps

1. **Read the full documentation:** See `README.md` for comprehensive information
2. **Review setup summary:** Check `SETUP_SUMMARY.md` for detailed changes
3. **Explore the API:** Use Swagger UI to test endpoints
4. **Create your first entity:** Start building your domain models
5. **Set up CI/CD:** Configure your deployment pipeline

## 🆘 Need Help?

- Check `README.md` for detailed documentation
- Review `SETUP_SUMMARY.md` for configuration details
- Check application logs in the console
- Verify `.env` file configuration
- Ensure all Docker services are healthy

## 🎉 You're Ready!

Your HealthConnect backend is now set up and running. Start building your application!

---

**Happy Coding! 🚀**

