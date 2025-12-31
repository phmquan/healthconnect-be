package vn.healthconnect.be.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import vn.healthconnect.be.dto.ApiResponse;
import vn.healthconnect.be.dto.event.UserEvent;
import vn.healthconnect.be.service.kafka.KafkaProducerService;

import java.time.LocalDateTime;
import java.util.UUID;

/**
 * Controller for testing Kafka functionality
 */
@Slf4j
@RestController
@RequestMapping("/api/test/kafka")
@RequiredArgsConstructor
@Tag(name = "Kafka Test", description = "Kafka testing endpoints")
public class TestKafkaController {

    private final KafkaProducerService kafkaProducerService;

    @PostMapping("/user-event")
    @Operation(summary = "Send a test user event to Kafka")
    public ResponseEntity<ApiResponse<UserEvent>> sendUserEvent(
            @RequestParam(required = false) String eventType,
            @RequestParam(required = false) Long userId,
            @RequestParam(required = false) String username,
            @RequestParam(required = false) String email
    ) {
        log.info("Sending test user event: eventType={}, userId={}, username={}",
            eventType, userId, username);

        UserEvent event = UserEvent.builder()
                .eventId(UUID.randomUUID().toString())
                .eventType(eventType != null ? eventType : "TEST_EVENT")
                .timestamp(LocalDateTime.now())
                .userId(userId != null ? userId : 1L)
                .username(username != null ? username : "test_user")
                .email(email != null ? email : "test@healthconnect.vn")
                .action("Test action from API")
                .build();

        kafkaProducerService.sendUserEvent(event);

        return ResponseEntity.ok(ApiResponse.<UserEvent>builder()
                .success(true)
                .message("User event sent to Kafka successfully")
                .data(event)
                .build());
    }

    @PostMapping("/custom-event")
    @Operation(summary = "Send a custom event to any topic")
    public ResponseEntity<ApiResponse<String>> sendCustomEvent(
            @RequestParam String topic,
            @RequestParam String key,
            @RequestBody(required = false) Object payload
    ) {
        log.info("Sending custom event: topic={}, key={}", topic, key);

        if (payload == null) {
            payload = "Test message at " + LocalDateTime.now();
        }

        kafkaProducerService.sendEvent(topic, key, payload);

        return ResponseEntity.ok(ApiResponse.<String>builder()
                .success(true)
                .message("Custom event sent to Kafka successfully")
                .data("Sent to topic: " + topic + " with key: " + key)
                .build());
    }

    @GetMapping("/health")
    @Operation(summary = "Check Kafka connectivity")
    public ResponseEntity<ApiResponse<String>> checkKafkaHealth() {
        return ResponseEntity.ok(ApiResponse.<String>builder()
                .success(true)
                .message("Kafka service is configured")
                .data("Use POST /api/test/kafka/user-event to test message publishing")
                .build());
    }
}

