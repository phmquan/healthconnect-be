package vn.healthconnect.be.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.Map;

@Slf4j
@RestController
@RequestMapping("/api/v1/test")
@Tag(name = "Test API", description = "Simple test endpoints for API verification")
public class TestApiController {

    @Operation(
            summary = "Simple ping test",
            description = "Returns a simple pong response to verify the API is working"
    )
    @ApiResponses(value = {
            @ApiResponse(
                    responseCode = "200",
                    description = "API is responding",
                    content = @Content(
                            mediaType = "application/json",
                            schema = @Schema(implementation = Map.class)
                    )
            )
    })
    @GetMapping("/ping")
    public ResponseEntity<Map<String, Object>> ping() {
        log.info("Ping endpoint called");
        Map<String, Object> response = new HashMap<>();
        response.put("message", "pong");
        response.put("timestamp", LocalDateTime.now().toString());
        response.put("status", "success");
        return ResponseEntity.ok(response);
    }

    @Operation(
            summary = "Echo test",
            description = "Echoes back the provided message"
    )
    @ApiResponses(value = {
            @ApiResponse(
                    responseCode = "200",
                    description = "Message echoed successfully",
                    content = @Content(
                            mediaType = "application/json",
                            schema = @Schema(implementation = Map.class)
                    )
            )
    })
    @GetMapping("/echo")
    public ResponseEntity<Map<String, Object>> echo(
            @Parameter(description = "Message to echo back", example = "Hello World")
            @RequestParam(defaultValue = "Hello World") String message) {
        log.info("Echo endpoint called with message: {}", message);
        Map<String, Object> response = new HashMap<>();
        response.put("originalMessage", message);
        response.put("echoed", message);
        response.put("timestamp", LocalDateTime.now().toString());
        response.put("length", message.length());
        return ResponseEntity.ok(response);
    }

    @Operation(
            summary = "Math operation test",
            description = "Performs a simple math operation on two numbers"
    )
    @ApiResponses(value = {
            @ApiResponse(
                    responseCode = "200",
                    description = "Calculation performed successfully",
                    content = @Content(
                            mediaType = "application/json",
                            schema = @Schema(implementation = Map.class)
                    )
            )
    })
    @GetMapping("/calculate")
    public ResponseEntity<Map<String, Object>> calculate(
            @Parameter(description = "First number", example = "10")
            @RequestParam(defaultValue = "0") double num1,
            @Parameter(description = "Second number", example = "5")
            @RequestParam(defaultValue = "0") double num2,
            @Parameter(description = "Operation: add, subtract, multiply, divide", example = "add")
            @RequestParam(defaultValue = "add") String operation) {
        log.info("Calculate endpoint called: {} {} {}", num1, operation, num2);

        Map<String, Object> response = new HashMap<>();
        response.put("num1", num1);
        response.put("num2", num2);
        response.put("operation", operation);

        double result = 0;
        switch (operation.toLowerCase()) {
            case "add":
                result = num1 + num2;
                break;
            case "subtract":
                result = num1 - num2;
                break;
            case "multiply":
                result = num1 * num2;
                break;
            case "divide":
                if (num2 != 0) {
                    result = num1 / num2;
                } else {
                    response.put("error", "Division by zero");
                    return ResponseEntity.badRequest().body(response);
                }
                break;
            default:
                response.put("error", "Invalid operation. Use: add, subtract, multiply, or divide");
                return ResponseEntity.badRequest().body(response);
        }

        response.put("result", result);
        response.put("timestamp", LocalDateTime.now().toString());
        return ResponseEntity.ok(response);
    }

    @Operation(
            summary = "POST test",
            description = "Tests POST method with a JSON payload"
    )
    @ApiResponses(value = {
            @ApiResponse(
                    responseCode = "200",
                    description = "Data received successfully",
                    content = @Content(
                            mediaType = "application/json",
                            schema = @Schema(implementation = Map.class)
                    )
            )
    })
    @PostMapping("/post-test")
    public ResponseEntity<Map<String, Object>> postTest(@RequestBody Map<String, Object> payload) {
        log.info("POST test endpoint called with payload: {}", payload);
        Map<String, Object> response = new HashMap<>();
        response.put("message", "Data received successfully");
        response.put("receivedPayload", payload);
        response.put("payloadSize", payload.size());
        response.put("timestamp", LocalDateTime.now().toString());
        return ResponseEntity.ok(response);
    }

    @Operation(
            summary = "Status code test",
            description = "Returns a specific HTTP status code"
    )
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "Success"),
            @ApiResponse(responseCode = "201", description = "Created"),
            @ApiResponse(responseCode = "400", description = "Bad Request"),
            @ApiResponse(responseCode = "404", description = "Not Found"),
            @ApiResponse(responseCode = "500", description = "Internal Server Error")
    })
    @GetMapping("/status/{code}")
    public ResponseEntity<Map<String, Object>> statusTest(
            @Parameter(description = "HTTP status code to return", example = "200")
            @PathVariable int code) {
        log.info("Status test endpoint called with code: {}", code);
        Map<String, Object> response = new HashMap<>();
        response.put("requestedStatusCode", code);
        response.put("timestamp", LocalDateTime.now().toString());

        return ResponseEntity.status(code).body(response);
    }
}

