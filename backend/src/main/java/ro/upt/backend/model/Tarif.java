package ro.upt.backend.model;

import jakarta.persistence.Column;
import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.math.BigDecimal;

@Entity
@Table(name = "tarife")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Tarif {

    @EmbeddedId
    private TarifId id;

    @Column(name = "pret_km", nullable = false, precision = 10, scale = 2)
    private BigDecimal pretKm;
}
