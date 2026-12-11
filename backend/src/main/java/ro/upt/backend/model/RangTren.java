package ro.upt.backend.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "ranguri_trenuri")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class RangTren {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(name = "denumire", nullable = false, unique = true, length = 50)
    private String denumire;
}
