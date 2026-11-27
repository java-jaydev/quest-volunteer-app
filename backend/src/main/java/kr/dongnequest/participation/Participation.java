package kr.dongnequest.participation;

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

import kr.dongnequest.auth.UserAccount;
import kr.dongnequest.quest.Quest;

@Entity
@Table(name = "participations")
public class Participation {

    @Id
    private UUID id;

    @ManyToOne(optional = false)
    @JoinColumn(name = "quest_id", nullable = false)
    private Quest quest;

    @ManyToOne(optional = false)
    @JoinColumn(name = "user_id", nullable = false)
    private UserAccount user;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private ParticipationState state;

    @Column(nullable = false)
    private boolean paused;

    @ManyToOne
    @JoinColumn(name = "reviewer_id")
    private UserAccount reviewer;

    @Column(name = "reviewed_at")
    private Instant reviewedAt;

    @Column(name = "review_note", length = 500)
    private String reviewNote;

    @Column(name = "credited_hours", precision = 4, scale = 2)
    private BigDecimal creditedHours;

    @Column(name = "active_seconds", nullable = false)
    private int activeSeconds;

    @Column(name = "distance_meters", nullable = false)
    private double distanceMeters;

    @ElementCollection(fetch = FetchType.LAZY)
    @CollectionTable(name = "participation_flags", joinColumns = @JoinColumn(name = "participation_id"))
    @Column(name = "code", nullable = false, length = 40)
    private Set<String> flags = new HashSet<>();

    protected Participation() {
    }
}
