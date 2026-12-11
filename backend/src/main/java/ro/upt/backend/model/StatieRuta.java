package ro.upt.backend.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "statii_rute")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class StatieRuta {

    @EmbeddedId
    private StatieRutaId id;

    @Column(name = "ordine", nullable = false)
    private Integer ordine;

    @Column(name = "km_de_la_start", nullable = false)
    private Integer kmDeLaStart;
}
