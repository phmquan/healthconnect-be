package vn.healthconnect.be.service.kafka;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.kafka.annotation.KafkaListener;
import org.springframework.kafka.support.KafkaHeaders;
import org.springframework.messaging.handler.annotation.Header;
import org.springframework.messaging.handler.annotation.Payload;
import org.springframework.stereotype.Service;
import vn.healthconnect.be.dto.event.UserEvent;

/**
 * Kafka consumer service for consuming events
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class KafkaConsumerService {

    /**
     * Consumer for user events
     */
    @KafkaListener(
        topics = "${kafka.topic.user-events:user-events}",
        groupId = "${spring.kafka.consumer.group-id}",
        containerFactory = "kafkaListenerContainerFactory"
    )
    public void consumeUserEvent(
            @Payload UserEvent event,
            @Header(KafkaHeaders.RECEIVED_TOPIC) String topic,
            @Header(KafkaHeaders.RECEIVED_PARTITION) int partition,
            @Header(KafkaHeaders.OFFSET) long offset
    ) {
        log.info("Received user event: eventId={}, eventType={}, userId={}, topic={}, partition={}, offset={}",
            event.getEventId(),
            event.getEventType(),
            event.getUserId(),
            topic,
            partition,
            offset);

        try {
            // Process the user event
            processUserEvent(event);
        } catch (Exception e) {
            log.error("Error processing user event: eventId={}, error={}",
                event.getEventId(), e.getMessage(), e);
            // You might want to send to a dead letter queue here
        }
    }

    /**
     * Consumer for notification events
     */
    @KafkaListener(
        topics = "${kafka.topic.notification-events:notification-events}",
        groupId = "${spring.kafka.consumer.group-id}",
        containerFactory = "kafkaListenerContainerFactory"
    )
    public void consumeNotificationEvent(
            @Payload Object event,
            @Header(KafkaHeaders.RECEIVED_TOPIC) String topic,
            @Header(KafkaHeaders.RECEIVED_PARTITION) int partition,
            @Header(KafkaHeaders.OFFSET) long offset
    ) {
        log.info("Received notification event: topic={}, partition={}, offset={}",
            topic, partition, offset);

        try {
            // Process the notification event
            processNotificationEvent(event);
        } catch (Exception e) {
            log.error("Error processing notification event: error={}", e.getMessage(), e);
        }
    }

    /**
     * Consumer for appointment events
     */
    @KafkaListener(
        topics = "${kafka.topic.appointment-events:appointment-events}",
        groupId = "${spring.kafka.consumer.group-id}",
        containerFactory = "kafkaListenerContainerFactory"
    )
    public void consumeAppointmentEvent(
            @Payload Object event,
            @Header(KafkaHeaders.RECEIVED_TOPIC) String topic,
            @Header(KafkaHeaders.RECEIVED_PARTITION) int partition,
            @Header(KafkaHeaders.OFFSET) long offset
    ) {
        log.info("Received appointment event: topic={}, partition={}, offset={}",
            topic, partition, offset);

        try {
            // Process the appointment event
            processAppointmentEvent(event);
        } catch (Exception e) {
            log.error("Error processing appointment event: error={}", e.getMessage(), e);
        }
    }

    /**
     * Process user event - implement your business logic here
     */
    private void processUserEvent(UserEvent event) {
        log.info("Processing user event: {}", event);
        // Add your business logic here
        // For example:
        // - Send welcome email for new user registration
        // - Update search index
        // - Sync with external systems
        // - etc.
    }

    /**
     * Process notification event - implement your business logic here
     */
    private void processNotificationEvent(Object event) {
        log.info("Processing notification event: {}", event);
        // Add your business logic here
        // For example:
        // - Send push notifications
        // - Send emails
        // - Send SMS
        // - etc.
    }

    /**
     * Process appointment event - implement your business logic here
     */
    private void processAppointmentEvent(Object event) {
        log.info("Processing appointment event: {}", event);
        // Add your business logic here
        // For example:
        // - Send appointment reminders
        // - Update calendar
        // - Notify healthcare providers
        // - etc.
    }
}

