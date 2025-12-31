package vn.healthconnect.be.dto.event;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * Base event class for Kafka messages
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class BaseEvent {
    private String eventId;
    private String eventType;
    private LocalDateTime timestamp;
    private String source;
}

