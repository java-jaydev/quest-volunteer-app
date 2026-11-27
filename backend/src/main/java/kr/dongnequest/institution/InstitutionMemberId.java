package kr.dongnequest.institution;

import java.io.Serializable;
import java.util.UUID;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;

@Embeddable
public class InstitutionMemberId implements Serializable {

    @Column(name = "institution_id")
    private UUID institutionId;

    @Column(name = "user_id")
    private UUID userId;

    protected InstitutionMemberId() {
    }

    @Override
    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof InstitutionMemberId that)) {
            return false;
        }
        return institutionId.equals(that.institutionId) && userId.equals(that.userId);
    }

    @Override
    public int hashCode() {
        return institutionId.hashCode() * 31 + userId.hashCode();
    }
}
