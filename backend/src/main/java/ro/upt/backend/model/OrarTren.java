package ro.upt.backend.model;

import jakarta.persistence.Column;
import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalTime;

@Entity
@Table(name = "orar_trenuri")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class OrarTren {

    @EmbeddedId
    private OrarTrenId id;

    @Column(name = "ora_sosire")
    private LocalTime oraSosire;

    @Column(name = "ora_plecare")
    private LocalTime oraPlecare;
}
