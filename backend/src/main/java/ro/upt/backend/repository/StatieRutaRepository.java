package ro.upt.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import ro.upt.backend.model.StatieRuta;

@Repository
public interface StatieRutaRepository extends JpaRepository<StatieRuta, Integer> {
}
