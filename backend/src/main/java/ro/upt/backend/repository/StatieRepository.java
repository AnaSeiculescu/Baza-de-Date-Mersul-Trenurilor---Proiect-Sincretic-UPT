package ro.upt.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import ro.upt.backend.model.Statie;

@Repository
public interface StatieRepository extends JpaRepository<Statie, Integer> {
}
