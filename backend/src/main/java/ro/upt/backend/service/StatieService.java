package ro.upt.backend.service;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import ro.upt.backend.dto.StatieResponseDTO;
import ro.upt.backend.model.Statie;
import ro.upt.backend.repository.StatieRepository;

import java.util.List;

@Service
@RequiredArgsConstructor
@Slf4j
public class StatieService {

    private final StatieRepository statieRepository;

    public List<StatieResponseDTO> getAllStations() {
        return statieRepository.findAllByOrderByNumeAsc().stream()
                .map(statie -> toDto(statie))
                .toList();
    }

    private StatieResponseDTO toDto(Statie statie) {
        return new StatieResponseDTO(statie.getId(), statie.getNume());
    }
}
