package vn.healthconnect.be.service.kafka;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.kafka.core.KafkaTemplate;
import org.springframework.kafka.support.SendResult;
import org.springframework.stereotype.Service;
import vn.healthconnect.be.dto.event.UserEvent;

import java.util.concurrent.CompletableFuture;

/**
 * Kafka producer service for publishing events
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class KafkaProducerService {

    private final KafkaTemplate<String, Object> kafkaTemplate;

    @Value("${kafka.topic.user-events:user-events}")
    private String userEventsTopic;

    @Value("${kafka.topic.notification-events:notification-events}")
    private String notificationEventsTopic;

    @Value("${kafka.topic.appointment-events:appointment-events}")
    private String appointmentEventsTopic;

    /**
     * Send user event to Kafka
     */
    public void sendUserEvent(UserEvent event) {
        CompletableFuture<SendResult<String, Object>> future =
            kafkaTemplate.send(userEventsTopic, event.getEventId(), event);

        future.whenComplete((result, ex) -> {
            if (ex == null) {
                log.info("User event sent successfully: eventId={}, topic={}, partition={}, offset={}",
                    event.getEventId(),
                    result.getRecordMetadata().topic(),
                    result.getRecordMetadata().partition(),
                    result.getRecordMetadata().offset());
            } else {
                log.error("Failed to send user event: eventId={}, error={}",
                    event.getEventId(), ex.getMessage(), ex);
            }
        });
    }

    /**
     * Send notification event to Kafka
     */
    public void sendNotificationEvent(String key, Object event) {
        CompletableFuture<SendResult<String, Object>> future =
            kafkaTemplate.send(notificationEventsTopic, key, event);

        future.whenComplete((result, ex) -> {
            if (ex == null) {
                log.info("Notification event sent successfully: key={}, topic={}, partition={}, offset={}",
                    key,
                    result.getRecordMetadata().topic(),
                    result.getRecordMetadata().partition(),
                    result.getRecordMetadata().offset());
            } else {
                log.error("Failed to send notification event: key={}, error={}",
                    key, ex.getMessage(), ex);
            }
        });
    }

    /**
     * Send appointment event to Kafka
     */
    public void sendAppointmentEvent(String key, Object event) {
        CompletableFuture<SendResult<String, Object>> future =
            kafkaTemplate.send(appointmentEventsTopic, key, event);

        future.whenComplete((result, ex) -> {
            if (ex == null) {
                log.info("Appointment event sent successfully: key={}, topic={}, partition={}, offset={}",
                    key,
                    result.getRecordMetadata().topic(),
                    result.getRecordMetadata().partition(),
                    result.getRecordMetadata().offset());
            } else {
                log.error("Failed to send appointment event: key={}, error={}",
                    key, ex.getMessage(), ex);
            }
        });
    }

    /**
     * Send generic event to any topic
     */
    public void sendEvent(String topic, String key, Object event) {
        CompletableFuture<SendResult<String, Object>> future =
            kafkaTemplate.send(topic, key, event);

        future.whenComplete((result, ex) -> {
            if (ex == null) {
                log.info("Event sent successfully: key={}, topic={}, partition={}, offset={}",
                    key,
                    result.getRecordMetadata().topic(),
                    result.getRecordMetadata().partition(),
                    result.getRecordMetadata().offset());
            } else {
                log.error("Failed to send event: topic={}, key={}, error={}",
                    topic, key, ex.getMessage(), ex);
            }
        });
    }
}

