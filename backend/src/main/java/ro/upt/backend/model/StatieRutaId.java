package ro.upt.backend.model;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;
import lombok.*;

import java.io.Serializable;

@Embeddable
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode
public class StatieRutaId implements Serializable {

    @Column(name = "id_ruta")
    private Integer idRuta;

    @Column(name = "id_statie")
    private Integer idStatie;
}
