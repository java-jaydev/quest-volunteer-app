package kr.dongnequest;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.web.server.LocalServerPort;
import org.springframework.boot.testcontainers.service.connection.ServiceConnection;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.client.RestClient;
import org.testcontainers.containers.PostgreSQLContainer;
import org.testcontainers.junit.jupiter.Container;
import org.testcontainers.junit.jupiter.Testcontainers;

import static org.assertj.core.api.Assertions.assertThat;

@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
@Testcontainers
class ApplicationBootIT {

    @Container
    @ServiceConnection
    static final PostgreSQLContainer<?> POSTGRES = new PostgreSQLContainer<>("postgres:16-alpine");

    @LocalServerPort
    private int port;

    @Autowired
    private JdbcTemplate jdbc;

    @Test
    void migrationsApplyAndHealthResponds() {
        Integer applied = jdbc.queryForObject(
                "select count(*) from flyway_schema_history where success",
                Integer.class);
        assertThat(applied).isEqualTo(1);

        Integer tables = jdbc.queryForObject(
                """
                select count(*) from information_schema.tables
                where table_schema = 'public'
                  and table_name in (
                    'users', 'guardian_consents', 'recognition_names',
                    'institutions', 'institution_members', 'quests',
                    'participations', 'track_points', 'photos', 'notices'
                  )
                """,
                Integer.class);
        assertThat(tables).isEqualTo(10);

        String body = RestClient.create()
                .get()
                .uri("http://localhost:" + port + "/api/health")
                .retrieve()
                .body(String.class);
        assertThat(body).contains("UP");
    }
}
