package ro.upt.backend.model;

import jakarta.persistence.Column;
import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "tren_tip_loc")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class TrenTipLoc {

    @EmbeddedId
    private TrenTipLocId id;

    @Column(name = "numar_locuri", nullable = false)
    private Integer numarLocuri;
}
