package ro.upt.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import ro.upt.backend.model.Tren;

@Repository
public interface TrenRepository extends JpaRepository<Tren, Integer> {
}
