package kr.dongnequest.auth;

import java.util.UUID;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "neighborhoods")
public class Neighborhood {

    @Id
    private UUID id;

    @Column(nullable = false, unique = true, length = 80)
    private String name;

    protected Neighborhood() {
    }
}
