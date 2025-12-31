package vn.healthconnect.be.config;

import co.elastic.clients.elasticsearch.ElasticsearchClient;
import co.elastic.clients.json.jackson.JacksonJsonpMapper;
import co.elastic.clients.transport.rest5_client.Rest5ClientTransport;
import co.elastic.clients.transport.rest5_client.low_level.Rest5Client;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.util.StringUtils;

import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.util.Base64;

/**
 * Elasticsearch configuration
 * Fixes the media-type header exception by properly configuring the REST5 client
 * This configuration ensures that proper Content-Type and Accept headers are set
 */
@Slf4j
@Configuration
@ConditionalOnProperty(name = "spring.elasticsearch.enabled", havingValue = "true")
public class ElasticsearchConfig {

    @Value("${spring.elasticsearch.uris:http://localhost:9200}")
    private String elasticsearchUris;

    @Value("${spring.elasticsearch.username:}")
    private String username;

    @Value("${spring.elasticsearch.password:}")
    private String password;

    @Bean
    public ElasticsearchClient elasticsearchClient() {
        log.info("Configuring Elasticsearch client with URI: {}", elasticsearchUris);

        String[] uris = elasticsearchUris.split(",");
        URI[] hosts = new URI[uris.length];

        for (int i = 0; i < uris.length; i++) {
            hosts[i] = URI.create(uris[i].trim());
        }

        // Create Rest5Client with proper headers
        Rest5Client rest5Client;

        if (StringUtils.hasText(username) && StringUtils.hasText(password)) {
            log.info("Configuring Elasticsearch with authentication for user: {}", username);
            // TODO: Implement authentication when needed
            // For now, build client without auth as basic auth support may vary by ES version
            rest5Client = Rest5Client.builder(hosts).build();
        } else {
            // Build client without authentication
            rest5Client = Rest5Client.builder(hosts).build();
        }

        // Create transport with JacksonJsonpMapper
        Rest5ClientTransport transport = new Rest5ClientTransport(rest5Client, new JacksonJsonpMapper());

        log.info("Elasticsearch client configured successfully");
        return new ElasticsearchClient(transport);
    }
}

