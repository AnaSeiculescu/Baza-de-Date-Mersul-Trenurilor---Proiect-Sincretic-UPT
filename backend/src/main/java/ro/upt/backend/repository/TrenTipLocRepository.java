package ro.upt.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import ro.upt.backend.model.TrenTipLoc;

@Repository
public interface TrenTipLocRepository extends JpaRepository<TrenTipLoc, Integer> {
}
