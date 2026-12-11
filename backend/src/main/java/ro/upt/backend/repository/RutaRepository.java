package ro.upt.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import ro.upt.backend.model.Ruta;

@Repository
public interface RutaRepository extends JpaRepository<Ruta, Integer> {
}
