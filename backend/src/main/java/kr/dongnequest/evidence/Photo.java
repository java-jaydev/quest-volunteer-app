package kr.dongnequest.evidence;

import java.time.Instant;
import java.util.UUID;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;

import kr.dongnequest.participation.Participation;

@Entity
@Table(name = "photos")
public class Photo {

    @Id
    private UUID id;

    @ManyToOne(optional = false)
    @JoinColumn(name = "participation_id", nullable = false)
    private Participation participation;

    @Column(name = "storage_key", nullable = false, length = 300)
    private String storageKey;

    @Column(name = "captured_at", nullable = false)
    private Instant capturedAt;

    private Double latitude;

    private Double longitude;

    @Column(name = "exif_captured_at")
    private Instant exifCapturedAt;

    @Column(name = "content_hash", nullable = false, length = 128)
    private String contentHash;

    protected Photo() {
    }
}
