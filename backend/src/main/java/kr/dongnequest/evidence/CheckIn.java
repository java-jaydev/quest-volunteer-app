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
import kr.dongnequest.quest.QuestCheckPoint;

@Entity
@Table(name = "check_ins")
public class CheckIn {

    @Id
    private UUID id;

    @ManyToOne(optional = false)
    @JoinColumn(name = "participation_id", nullable = false)
    private Participation participation;

    @ManyToOne(optional = false)
    @JoinColumn(name = "quest_check_in_id", nullable = false)
    private QuestCheckPoint questCheckPoint;

    @Column(nullable = false)
    private double latitude;

    @Column(nullable = false)
    private double longitude;

    @Column(name = "checked_at", nullable = false)
    private Instant checkedAt;

    @Column(name = "distance_meters", nullable = false)
    private double distanceMeters;

    @Column(name = "within_radius", nullable = false)
    private boolean withinRadius;

    protected CheckIn() {
    }
}
