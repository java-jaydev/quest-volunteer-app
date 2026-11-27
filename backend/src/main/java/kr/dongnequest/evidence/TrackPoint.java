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
@Table(name = "track_points")
public class TrackPoint {

    @Id
    private UUID id;

    @ManyToOne(optional = false)
    @JoinColumn(name = "participation_id", nullable = false)
    private Participation participation;

    @Column(nullable = false)
    private double latitude;

    @Column(nullable = false)
    private double longitude;

    @Column(name = "recorded_at", nullable = false)
    private Instant recordedAt;

    @Column(name = "accuracy_meters")
    private Double accuracyMeters;

    @Column(name = "speed_mps")
    private Double speedMps;

    @Column(name = "mock_location", nullable = false)
    private boolean mockLocation;

    protected TrackPoint() {
    }
}
