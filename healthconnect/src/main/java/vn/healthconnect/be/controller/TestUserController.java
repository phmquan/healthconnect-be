package vn.healthconnect.be.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import vn.healthconnect.be.dto.UserDto;

import java.util.*;
import java.util.concurrent.ConcurrentHashMap;

@Slf4j
@RestController
@RequestMapping("/api/v1/test/users")
@Tag(name = "Test Users", description = "Test API endpoints for user management (In-memory storage)")
public class TestUserController {

    // In-memory storage for testing
    private final Map<String, UserDto> userStorage = new ConcurrentHashMap<>();

    public TestUserController() {
        // Add some sample data
        initializeSampleData();
    }

    private void initializeSampleData() {
        UserDto user1 = UserDto.builder()
                .id(UUID.randomUUID().toString())
                .username("john_trainer")
                .email("john.trainer@healthconnect.vn")
                .firstName("John")
                .lastName("Smith")
                .role("personal_trainer")
                .location("Ho Chi Minh City, Vietnam")
                .build();

        UserDto user2 = UserDto.builder()
                .id(UUID.randomUUID().toString())
                .username("sarah_nutritionist")
                .email("sarah.nutritionist@healthconnect.vn")
                .firstName("Sarah")
                .lastName("Johnson")
                .role("nutritionist")
                .location("Hanoi, Vietnam")
                .build();

        userStorage.put(user1.getId(), user1);
        userStorage.put(user2.getId(), user2);

        log.info("Initialized sample data with {} users", userStorage.size());
    }

    @Operation(
            summary = "Get all users",
            description = "Retrieve a list of all users from in-memory storage"
    )
    @ApiResponses(value = {
            @ApiResponse(
                    responseCode = "200",
                    description = "Successfully retrieved all users",
                    content = @Content(
                            mediaType = "application/json",
                            schema = @Schema(implementation = UserDto.class)
                    )
            )
    })
    @GetMapping
    public ResponseEntity<vn.healthconnect.be.dto.ApiResponse<List<UserDto>>> getAllUsers() {
        log.info("Getting all users");
        List<UserDto> users = new ArrayList<>(userStorage.values());
        return ResponseEntity.ok(vn.healthconnect.be.dto.ApiResponse.success(
                "Retrieved " + users.size() + " users", users));
    }

    @Operation(
            summary = "Get user by ID",
            description = "Retrieve a specific user by their unique identifier"
    )
    @ApiResponses(value = {
            @ApiResponse(
                    responseCode = "200",
                    description = "User found and returned",
                    content = @Content(
                            mediaType = "application/json",
                            schema = @Schema(implementation = UserDto.class)
                    )
            ),
            @ApiResponse(
                    responseCode = "404",
                    description = "User not found",
                    content = @Content(mediaType = "application/json")
            )
    })
    @GetMapping("/{id}")
    public ResponseEntity<vn.healthconnect.be.dto.ApiResponse<UserDto>> getUserById(
            @Parameter(description = "User ID", required = true)
            @PathVariable String id) {
        log.info("Getting user by id: {}", id);

        UserDto user = userStorage.get(id);
        if (user == null) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(vn.healthconnect.be.dto.ApiResponse.error("User not found with id: " + id));
        }

        return ResponseEntity.ok(vn.healthconnect.be.dto.ApiResponse.success(user));
    }

    @Operation(
            summary = "Create a new user",
            description = "Create a new user with the provided information"
    )
    @ApiResponses(value = {
            @ApiResponse(
                    responseCode = "201",
                    description = "User created successfully",
                    content = @Content(
                            mediaType = "application/json",
                            schema = @Schema(implementation = UserDto.class)
                    )
            ),
            @ApiResponse(
                    responseCode = "400",
                    description = "Invalid input data",
                    content = @Content(mediaType = "application/json")
            )
    })
    @PostMapping
    public ResponseEntity<vn.healthconnect.be.dto.ApiResponse<UserDto>> createUser(
            @Valid @RequestBody UserDto userDto) {
        log.info("Creating new user: {}", userDto.getUsername());

        String newId = UUID.randomUUID().toString();
        userDto.setId(newId);
        userStorage.put(newId, userDto);

        return ResponseEntity.status(HttpStatus.CREATED)
                .body(vn.healthconnect.be.dto.ApiResponse.success("User created successfully", userDto));
    }

    @Operation(
            summary = "Update an existing user",
            description = "Update user information by user ID"
    )
    @ApiResponses(value = {
            @ApiResponse(
                    responseCode = "200",
                    description = "User updated successfully",
                    content = @Content(
                            mediaType = "application/json",
                            schema = @Schema(implementation = UserDto.class)
                    )
            ),
            @ApiResponse(
                    responseCode = "404",
                    description = "User not found",
                    content = @Content(mediaType = "application/json")
            ),
            @ApiResponse(
                    responseCode = "400",
                    description = "Invalid input data",
                    content = @Content(mediaType = "application/json")
            )
    })
    @PutMapping("/{id}")
    public ResponseEntity<vn.healthconnect.be.dto.ApiResponse<UserDto>> updateUser(
            @Parameter(description = "User ID", required = true)
            @PathVariable String id,
            @Valid @RequestBody UserDto userDto) {
        log.info("Updating user: {}", id);

        if (!userStorage.containsKey(id)) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(vn.healthconnect.be.dto.ApiResponse.error("User not found with id: " + id));
        }

        userDto.setId(id);
        userStorage.put(id, userDto);

        return ResponseEntity.ok(vn.healthconnect.be.dto.ApiResponse.success("User updated successfully", userDto));
    }

    @Operation(
            summary = "Delete a user",
            description = "Delete a user by their ID"
    )
    @ApiResponses(value = {
            @ApiResponse(
                    responseCode = "200",
                    description = "User deleted successfully",
                    content = @Content(mediaType = "application/json")
            ),
            @ApiResponse(
                    responseCode = "404",
                    description = "User not found",
                    content = @Content(mediaType = "application/json")
            )
    })
    @DeleteMapping("/{id}")
    public ResponseEntity<vn.healthconnect.be.dto.ApiResponse<Void>> deleteUser(
            @Parameter(description = "User ID", required = true)
            @PathVariable String id) {
        log.info("Deleting user: {}", id);

        if (!userStorage.containsKey(id)) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(vn.healthconnect.be.dto.ApiResponse.error("User not found with id: " + id));
        }

        userStorage.remove(id);

        return ResponseEntity.ok(vn.healthconnect.be.dto.ApiResponse.success("User deleted successfully", null));
    }

    @Operation(
            summary = "Search users by role",
            description = "Find users by their role"
    )
    @ApiResponses(value = {
            @ApiResponse(
                    responseCode = "200",
                    description = "Users found",
                    content = @Content(
                            mediaType = "application/json",
                            schema = @Schema(implementation = UserDto.class)
                    )
            )
    })
    @GetMapping("/search")
    public ResponseEntity<vn.healthconnect.be.dto.ApiResponse<List<UserDto>>> searchUsersByRole(
            @Parameter(description = "User role to search for", example = "personal_trainer")
            @RequestParam(required = false) String role) {
        log.info("Searching users by role: {}", role);

        List<UserDto> filteredUsers = userStorage.values().stream()
                .filter(user -> role == null || role.isEmpty() || role.equalsIgnoreCase(user.getRole()))
                .toList();

        return ResponseEntity.ok(vn.healthconnect.be.dto.ApiResponse.success(
                "Found " + filteredUsers.size() + " users", filteredUsers));
    }
}

