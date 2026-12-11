package ro.upt.backend.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "rute")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Ruta {

    @Id@GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(name = "denumire", nullable = false, unique = true, length = 100)
    private String denumire;

    @ManyToOne
    @JoinColumn(name = "id_statie_plecare", nullable = false)
    private Statie statiePlecare;

    @ManyToOne
    @JoinColumn(name = "id_statie_sosire", nullable = false)
    private Statie statieSosire;
}
