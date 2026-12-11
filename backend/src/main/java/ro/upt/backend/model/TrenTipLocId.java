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
public class TrenTipLocId implements Serializable {

    @Column(name = "id_tren")
    private Integer idTren;

    @Column(name = "id_tip_loc")
    private Integer idTipLoc;
}
