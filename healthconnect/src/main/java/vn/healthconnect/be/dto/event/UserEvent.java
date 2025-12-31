package vn.healthconnect.be.dto.event;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * User event for Kafka messages
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class UserEvent {
    private String eventId;
    private String eventType; // CREATED, UPDATED, DELETED
    private LocalDateTime timestamp;
    private Long userId;
    private String username;
    private String email;
    private String action;
}

