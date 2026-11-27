package kr.dongnequest.auth;

import java.time.Instant;
import java.util.UUID;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "recognition_names")
public class RecognitionName {

    @Id
    @Column(name = "user_id")
    private UUID userId;

    @Column(name = "real_name", nullable = false, length = 80)
    private String realName;

    @Column(name = "opted_in_at", nullable = false)
    private Instant optedInAt;

    protected RecognitionName() {
    }
}
