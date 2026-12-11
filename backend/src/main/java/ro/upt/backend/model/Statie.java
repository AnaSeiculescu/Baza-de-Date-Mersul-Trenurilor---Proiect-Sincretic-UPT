package ro.upt.backend.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "statii")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Statie {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(name = "nume", nullable = false, unique = true, length = 100)
    private String nume;
}
