package ro.upt.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import ro.upt.backend.model.RangTren;

@Repository
public interface RangTrenRepository extends JpaRepository<RangTren, Integer> {
}
