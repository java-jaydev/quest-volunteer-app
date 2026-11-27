package kr.dongnequest.institution;

import jakarta.persistence.Column;
import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.Table;

@Entity
@Table(name = "institution_members")
public class InstitutionMember {

    @EmbeddedId
    private InstitutionMemberId id;

    @Enumerated(EnumType.STRING)
    @Column(name = "member_role", nullable = false, length = 20)
    private MemberRole memberRole;

    @Column(name = "nickname_snapshot", nullable = false, length = 40)
    private String nicknameSnapshot;

    protected InstitutionMember() {
    }
}
