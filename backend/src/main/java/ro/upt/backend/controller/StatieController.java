package ro.upt.backend.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import ro.upt.backend.dto.StatieResponseDTO;
import ro.upt.backend.service.StatieService;

import java.util.List;

@RestController
@RequestMapping("/api/statii")
@RequiredArgsConstructor
public class StatieController {

    private final StatieService statieService;

    @GetMapping
    public List<StatieResponseDTO> getAllStations() {
        return statieService.getAllStations();
    }
}
