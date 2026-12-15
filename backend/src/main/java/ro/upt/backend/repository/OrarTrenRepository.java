package ro.upt.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import ro.upt.backend.model.OrarTren;
import ro.upt.backend.model.OrarTrenId;

@Repository
public interface OrarTrenRepository extends JpaRepository<OrarTren, OrarTrenId> {
}
