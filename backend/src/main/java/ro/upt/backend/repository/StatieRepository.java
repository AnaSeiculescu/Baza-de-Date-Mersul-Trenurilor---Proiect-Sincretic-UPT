package ro.upt.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import ro.upt.backend.model.Statie;

import java.util.List;

@Repository
public interface StatieRepository extends JpaRepository<Statie, Integer> {

    List<Statie> findAllByOrderByNumeAsc();
}
