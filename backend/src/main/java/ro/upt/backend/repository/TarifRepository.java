package ro.upt.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import ro.upt.backend.model.Tarif;
import ro.upt.backend.model.TarifId;

@Repository
public interface TarifRepository extends JpaRepository<Tarif, TarifId> {
}
