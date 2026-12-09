-- CALCULAREA PRETULUI SI INTRODUCEREA BILETELOR


-- Verificarea statiilor de urcare si de coborare
-- Verificam daca un pasager poate cumpara un bilet pentru un anumit tren, intre 2 statii alese
-- Pentru asta trebuie ca:
-- - Trenul sa opreasca in ambele statii
-- - Statia de urcare sa fie inaintea statiei de cobarare pe ruta trenului (ordinea statiilor pe ruta)
-- Afisam numarul trenului, numele statiei de urcare, numele statiei de coborare, oridinea pe ruta a statiei de urcare si ordinea pe ruta a statiei de coborare

-- Alegem un traseu valid, trenul 1692, cu urcare in Caransebes si coborare in Craiova
SELECT
    t.numar,                         -- Afisam numarul trenului
    su.nume AS statie_urcare,        -- Afisam numele statiei de urcare
    sc.nume AS statie_coborare,      -- Afisam numele statiei de coborare
    sru.ordine AS ordine_urcare,     -- Afisam pozitia statiei de urcare pe ruta
    src.ordine AS ordine_coborare    -- Afisam pozitia statiei de coborare pe ruta

FROM trenuri t                       -- Pornim de la tabelul trenuri, cu aliasul t

JOIN orar_trenuri ou ON t.id = ou.id_tren
-- Asociem trenul cu statiile in care opreste, pentru a identifica statia de urcare

JOIN orar_trenuri oc ON t.id = oc.id_tren
-- Asociem acelasi tren cu statiile in care opreste, pentru a identifica statia de coborare

JOIN statii su ON ou.id_statie = su.id
-- Obtinem numele statiei de urcare

JOIN statii sc ON oc.id_statie = sc.id
-- Obtinem numele statiei de coborare

JOIN statii_rute sru ON t.id_ruta = sru.id_ruta
    -- Selectam statiile care apartin rutei trenului
    AND ou.id_statie = sru.id_statie
    -- Identificam statia de urcare si pozitia ei pe ruta

JOIN statii_rute src ON t.id_ruta = src.id_ruta
    -- Selectam statiile care apartin rutei trenului
    AND oc.id_statie = src.id_statie
    -- Identificam statia de coborare si pozitia ei pe ruta

WHERE t.numar = '1692'               -- Cautam trenul 1692
    AND su.nume = 'Caransebes'        -- Alegem statia de urcare
    AND sc.nume = 'Craiova'           -- Alegem statia de coborare
    AND sru.ordine < src.ordine;      -- Verificam ca urcarea este inaintea coborarii


-- Calcularea distantei dintre 2 statii (distanta dintre statia de urcare si statia de coborare)
-- Folosim km_de_la_start din tabelul statii_rute
-- Calculam distanta parcursa de trenul 1692 intre Caransebes (urcare) si Craiova (coborare)
SELECT
    t.numar AS tren,
    su.km_de_la_start AS km_urcare,
    sc.km_de_la_start AS km_coborare,
    sc.km_de_la_start - su.km_de_la_start AS distanta_km
FROM trenuri t
JOIN statii_rute su ON t.id_ruta = su.id_ruta
JOIN statii_rute sc ON t.id_ruta = sc.id_ruta
WHERE t.numar = '1692'
    AND su.id_statie = 3    -- Caransebes
    AND sc.id_statie = 6    -- Craiova
    AND su.ordine < sc.ordine;
-- Interogarea calculeaza distanta dintre 2 statii de pe ruta trenului, dar nu verifica daca trenul opreste efectiv in aceste statii


-- Identificam tariful pe km pentru un tren
-- Cautam pretul pe km pentru trenul 1692, la clasa II
-- Trenul 1692 are rangul Regio-Express (id_rang = 2)
-- Clasa II are id_tip_loc = 2
-- Tabelul tarife conține prețul pe kilometru pentru fiecare combinație de rang și tip de loc
SELECT
    t.numar AS tren,              -- Afisam numarul trenului
    tl.denumire AS tip_loc,       -- Afisam denumirea tipului de loc
    tr.pret_km                    -- Afisam pretul pe kilometru

FROM trenuri t                    -- Pornim de la tabelul trenuri, cu aliasul t

JOIN tarife tr ON t.id_rang = tr.id_rang
-- Asociem trenul cu tarifele corespunzatoare rangului sau

JOIN tipuri_locuri tl ON tr.id_tip_loc = tl.id
-- Identificam denumirea tipului de loc corespunzator tarifului

JOIN tren_tip_loc ttl ON t.id = ttl.id_tren
-- Identificam tipurile de locuri asociate trenului ales

    AND tl.id = ttl.id_tip_loc
    -- Verificam ca tipul de loc pentru care am gasit tariful exista si in tren

WHERE t.numar = '1692'            -- Alegem trenul 1692
    AND tl.id = 2;                -- Alegem tipul de loc Clasa II
-- Interogarea verifica daca tipul de loc este oferit de tren, NU daca mai exista locuri libere pentru o anumita calatorie.


-- Calcularea pretului final al unui bilet
-- Calculam pretul unui bilet pentru trenul 1692, de la Caransebes la Craiova, la Clasa II
-- Ne folosim logica din cele 2 interogari anterioare
SELECT
    t.numar AS tren,                  -- Numarul trenului
    tl.denumire AS tip_loc,           -- Tipul de loc
    su.km_de_la_start AS km_urcare,   -- Kilometrii statiei de urcare
    sc.km_de_la_start AS km_coborare, -- Kilometrii statiei de coborare
    sc.km_de_la_start - su.km_de_la_start AS distanta_km,
    tr.pret_km,                       -- Tariful pe kilometru
    (sc.km_de_la_start - su.km_de_la_start) * tr.pret_km AS pret_bilet

FROM trenuri t

JOIN statii_rute su ON t.id_ruta = su.id_ruta
    -- Identificam statia de urcare pe ruta trenului

JOIN statii_rute sc ON t.id_ruta = sc.id_ruta
    -- Identificam statia de coborare pe ruta trenului

JOIN tarife tr ON t.id_rang = tr.id_rang
    -- Identificam tarifele corespunzatoare rangului trenului

JOIN tipuri_locuri tl ON tr.id_tip_loc = tl.id
    -- Identificam tipul de loc corespunzator tarifului

JOIN tren_tip_loc ttl ON t.id = ttl.id_tren
    AND tl.id = ttl.id_tip_loc
    -- Verificam daca trenul ofera tipul de loc ales

WHERE t.numar = '1692'
    AND su.id_statie = 3              -- Caransebes
    AND sc.id_statie = 6              -- Craiova
    AND tl.id = 2                     -- Clasa II
    AND su.ordine < sc.ordine;        -- Urcarea trebuie sa fie inaintea coborarii
-- Interogarea nu verifica daca trenul si opreste in ambele statii


-- Inregistram in tabelul bilete cateva date demonstrative
-- Folosim trenurile, statiile, tipurile de locuri si tarifele inserate deja
-- Pentru fiecare bilet pretul este calculat cu formula: Pret bilet = Distanta (km) x Tarif (lei/km)
INSERT INTO bilete (
    id_tren,
    id_statie_urcare,
    id_statie_coborare,
    id_tip_loc,
    data_calatoriei,
    data_vanzarii,
    pret
)
VALUES
    -- Tren 1692, Caransebes -> Craiova, Clasa II
    (1, 3, 6, 2, '2026-12-15', '2026-12-09 10:30:00', 63.00),

    -- Tren 1694, Timisoara Nord -> Lugoj, Clasa II
    (2, 1, 2, 2, '2026-12-16', '2026-12-09 11:00:00', 12.00),

    -- Tren 1740, Timisoara Nord -> Brasov, Clasa I
    (7, 1, 14, 1, '2026-12-17', '2026-12-10 09:15:00', 312.00),

    -- Tren P201, Arad -> Brasov, Cuseta
    (8, 9, 14, 3, '2026-12-18', '2026-12-10 14:20:00', 348.75);
-- Toate exemplele folosesc statii in care trenurile opresc, si tipuri de locuri oferite de trenurile respective