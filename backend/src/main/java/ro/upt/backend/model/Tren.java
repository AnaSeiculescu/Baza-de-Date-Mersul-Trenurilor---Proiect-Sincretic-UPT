package ro.upt.backend.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "trenuri")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Tren {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(name = "numar", nullable = false, unique = true, length = 20)
    private String numar;

    @Column(name = "categorie", nullable = false, length = 10)
    private String categorie;

    @ManyToOne
    @JoinColumn(name = "id_rang", nullable = false)
    private RangTren rang;

    @ManyToOne
    @JoinColumn(name = "id_ruta", nullable = false)
    private Ruta ruta;
}
