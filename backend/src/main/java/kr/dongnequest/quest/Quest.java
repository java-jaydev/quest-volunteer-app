package kr.dongnequest.quest;

import java.math.BigDecimal;
import java.time.Instant;
import java.util.HashSet;
import java.util.Set;
import java.util.UUID;

import jakarta.persistence.CollectionTable;
import jakarta.persistence.Column;
import jakarta.persistence.ElementCollection;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.FetchType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;

import kr.dongnequest.institution.Institution;

@Entity
@Table(name = "quests")
public class Quest {

    @Id
    private UUID id;

    @ManyToOne(optional = false)
    @JoinColumn(name = "institution_id", nullable = false)
    private Institution institution;

    @Column(nullable = false, length = 120)
    private String title;

    @Column(nullable = false, length = 200)
    private String summary;

    @Column(name = "guide_text", nullable = false, length = 500)
    private String guideText;

    @Column(name = "activity_type", nullable = false, length = 40)
    private String activityType;

    @Column(name = "location_name", nullable = false, length = 120)
    private String locationName;

    @Column(nullable = false)
    private double latitude;

    @Column(nullable = false)
    private double longitude;

    @Enumerated(EnumType.STRING)
    @Column(name = "area_mode", nullable = false, length = 20)
    private AreaMode areaMode;

    @Column(name = "radius_meters")
    private Integer radiusMeters;

    @Column(name = "starts_at", nullable = false)
    private Instant startsAt;

    @Column(name = "ends_at", nullable = false)
    private Instant endsAt;

    @Column(name = "expected_minutes", nullable = false)
    private int expectedMinutes;

    @Column(nullable = false)
    private int capacity;

    @ElementCollection(fetch = FetchType.LAZY)
    @CollectionTable(name = "quest_required_proofs", joinColumns = @JoinColumn(name = "quest_id"))
    @Column(name = "proof", nullable = false, length = 20)
    @Enumerated(EnumType.STRING)
    private Set<ProofKind> requiredProof = new HashSet<>();

    @Column(name = "max_credited_hours", nullable = false, precision = 4, scale = 2)
    private BigDecimal maxCreditedHours;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private QuestStatus status;

    protected Quest() {
    }
}
