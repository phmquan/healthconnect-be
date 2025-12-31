package vn.healthconnect.be.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import vn.healthconnect.be.dto.HealthCheckResponse;

import javax.sql.DataSource;
import java.sql.Connection;
import java.util.HashMap;
import java.util.Map;

@Slf4j
@RestController
@RequestMapping("/api/v1/health")
@Tag(name = "Health Check", description = "Health check and monitoring endpoints")
public class HealthController {

    private final DataSource dataSource;
    private final RedisTemplate<String, Object> redisTemplate;

    @Value("${spring.application.name}")
    private String applicationName;

    @Value("${server.port:8080}")
    private String serverPort;

    public HealthController(DataSource dataSource, RedisTemplate<String, Object> redisTemplate) {
        this.dataSource = dataSource;
        this.redisTemplate = redisTemplate;
    }

    @Operation(
            summary = "Basic health check",
            description = "Returns basic application health status"
    )
    @ApiResponses(value = {
            @ApiResponse(
                    responseCode = "200",
                    description = "Application is healthy",
                    content = @Content(
                            mediaType = "application/json",
                            schema = @Schema(implementation = Map.class)
                    )
            )
    })
    @GetMapping
    public ResponseEntity<Map<String, String>> healthCheck() {
        log.info("Health check endpoint called");
        Map<String, String> response = new HashMap<>();
        response.put("status", "UP");
        response.put("application", applicationName);
        response.put("message", "HealthConnect API is running");
        return ResponseEntity.ok(response);
    }

    @Operation(
            summary = "Detailed health check",
            description = "Returns detailed health status including database and redis connectivity"
    )
    @ApiResponses(value = {
            @ApiResponse(
                    responseCode = "200",
                    description = "Detailed health status retrieved successfully",
                    content = @Content(
                            mediaType = "application/json",
                            schema = @Schema(implementation = HealthCheckResponse.class)
                    )
            ),
            @ApiResponse(
                    responseCode = "503",
                    description = "One or more services are unavailable",
                    content = @Content(mediaType = "application/json")
            )
    })
    @GetMapping("/detailed")
    public ResponseEntity<vn.healthconnect.be.dto.ApiResponse<HealthCheckResponse>> detailedHealthCheck() {
        log.info("Detailed health check endpoint called");

        HealthCheckResponse.DatabaseStatus dbStatus = checkDatabaseConnection();
        HealthCheckResponse.RedisStatus redisStatus = checkRedisConnection();

        boolean isHealthy = "UP".equals(dbStatus.getStatus()) && "UP".equals(redisStatus.getStatus());

        HealthCheckResponse healthCheck = HealthCheckResponse.builder()
                .status(isHealthy ? "UP" : "DEGRADED")
                .applicationName(applicationName)
                .version("1.0.0")
                .environment("development")
                .database(dbStatus)
                .redis(redisStatus)
                .build();

        HttpStatus httpStatus = isHealthy ? HttpStatus.OK : HttpStatus.SERVICE_UNAVAILABLE;

        return ResponseEntity.status(httpStatus)
                .body(vn.healthconnect.be.dto.ApiResponse.success(healthCheck));
    }

    @Operation(
            summary = "Get application info",
            description = "Returns basic information about the application"
    )
    @ApiResponses(value = {
            @ApiResponse(
                    responseCode = "200",
                    description = "Application info retrieved successfully",
                    content = @Content(mediaType = "application/json")
            )
    })
    @GetMapping("/info")
    public ResponseEntity<vn.healthconnect.be.dto.ApiResponse<Map<String, String>>> getInfo() {
        log.info("Info endpoint called");
        Map<String, String> info = new HashMap<>();
        info.put("name", applicationName);
        info.put("version", "1.0.0");
        info.put("description", "HealthConnect - Fitness & Wellness Professional Networking Platform");
        info.put("port", serverPort);
        info.put("java.version", System.getProperty("java.version"));

        return ResponseEntity.ok(vn.healthconnect.be.dto.ApiResponse.success("Application info retrieved", info));
    }

    private HealthCheckResponse.DatabaseStatus checkDatabaseConnection() {
        try (Connection connection = dataSource.getConnection()) {
            if (connection.isValid(2)) {
                return HealthCheckResponse.DatabaseStatus.builder()
                        .status("UP")
                        .message("Database connection is healthy")
                        .build();
            } else {
                return HealthCheckResponse.DatabaseStatus.builder()
                        .status("DOWN")
                        .message("Database connection validation failed")
                        .build();
            }
        } catch (Exception e) {
            log.error("Database health check failed", e);
            return HealthCheckResponse.DatabaseStatus.builder()
                    .status("DOWN")
                    .message("Database connection failed: " + e.getMessage())
                    .build();
        }
    }

    private HealthCheckResponse.RedisStatus checkRedisConnection() {
        try {
            String pingResult = redisTemplate.getConnectionFactory().getConnection().ping();
            if ("PONG".equals(pingResult)) {
                return HealthCheckResponse.RedisStatus.builder()
                        .status("UP")
                        .message("Redis connection is healthy")
                        .build();
            } else {
                return HealthCheckResponse.RedisStatus.builder()
                        .status("DOWN")
                        .message("Redis ping failed")
                        .build();
            }
        } catch (Exception e) {
            log.error("Redis health check failed", e);
            return HealthCheckResponse.RedisStatus.builder()
                    .status("DOWN")
                    .message("Redis connection failed: " + e.getMessage())
                    .build();
        }
    }
}

