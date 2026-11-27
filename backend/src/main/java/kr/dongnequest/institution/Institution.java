package kr.dongnequest.institution;

import java.time.Instant;
import java.util.UUID;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;

import kr.dongnequest.auth.Neighborhood;
import kr.dongnequest.auth.UserAccount;

@Entity
@Table(name = "institutions")
public class Institution {

    @Id
    private UUID id;

    @Column(nullable = false, length = 120)
    private String name;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private InstitutionKind kind;

    @ManyToOne
    @JoinColumn(name = "neighborhood_id")
    private Neighborhood neighborhood;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private InstitutionStatus status;

    @Column(name = "approved_at")
    private Instant approvedAt;

    @ManyToOne
    @JoinColumn(name = "approved_by")
    private UserAccount approvedBy;

    protected Institution() {
    }
}
