-- AFISAREA PLECARILOR SI SOSIRILOR


-- Cautam toate trenurile care pleaca dintr-o statie aleasa, inclusiv trenurile care opresc acolo pe parcurs
-- Excludem trenurile care doar sosesc aici si nu mai pleaca
-- Asociem tabelul orar_trenuri cu tabelul trenuri si cu tabelul statii
-- Afisam numarul trenului, numele statiei si ora plecarii
SELECT
    t.numar,
    s.nume AS statie,
    o.ora_plecare
FROM orar_trenuri o
JOIN trenuri t ON o.id_tren = t.id
JOIN statii s ON o.id_statie = s.id
WHERE s.nume = 'Timisoara Nord'
    AND o.ora_plecare IS NOT NULL;


-- Cautam toate trenurile care sosesc intr-o statie aleasa
-- Inclusiv trenurile care opresc acolo pe parcursul rutei
-- Excludem trenurile care au statia de start a rutei aici (adica opririle cu ora de sosire NULL)
-- Asociem tabelul orar_trenuri cu tabelul trenuri si cu tabelul statii
-- Afisam numarul trenului, numele statiei si ora sosirii
SELECT
    t.numar,
    s.nume AS statie,
    o.ora_sosire
FROM orar_trenuri o
JOIN trenuri t ON o.id_tren = t.id
JOIN statii s ON o.id_statie = s.id
WHERE s.nume = 'Brasov'
    AND o.ora_sosire IS NOT NULL;


-- Cautam trenurile care pleaca dintr-o statie aleasa numai intr-un interval orar specificat
-- Asociem tabelul orar_trenuri cu tabelul trenuri si cu tabelul statii
-- Ordonam rezultatele cronologic, de la cea mai devreme plecare la cea mai tarzie
-- Afisam numarul trenului, numele statiei si ora plecarii
SELECT
    t.numar,
    s.nume AS statie,
    o.ora_plecare
FROM orar_trenuri o
JOIN trenuri t ON o.id_tren = t.id
JOIN statii s ON o.id_statie = s.id
WHERE s.nume = 'Timisoara Nord'
    AND o.ora_plecare BETWEEN '08:00' AND '12:00'
ORDER BY o.ora_plecare ASC;


-- Cautam trenurile care pleaca dintr-o statie aleasa, pentru o data solicitata, intr-un interval orar specificat
-- Asociem tabelul orar_trenuri cu tabelul trenuri si cu tabelul statii
-- Ordonam rezultatele cronologic, de la cea mai devreme plecare la cea mai tarzie
-- Afisam numarul trenului, numele statiei, data ceruta si ora plecarii
SELECT
    t.numar,
    s.nume AS statie,
    DATE '2026-12-15' AS data_plecarii,
    o.ora_plecare
FROM orar_trenuri o
JOIN trenuri t ON o.id_tren = t.id
JOIN statii s ON o.id_statie = s.id
WHERE s.nume = 'Timisoara Nord'
    AND o.ora_plecare BETWEEN '08:00' AND '12:00'
ORDER BY o.ora_plecare ASC;


-- Un tren Regio-Express nu ar trebui sa opreasca in toate statiile de pe ruta lui
-- Verificam ca un tren Regio-Express apare in rezultatele cautarii de plecari si sosiri NUMAI pentru statiile in care opreste efectiv
-- NU pentru TOATE statiile de pe ruta sa
-- Alegem sa cautam trenul 1692 (Regio-Express) care circula pe ruta Timisoara-Nord -> Bucuresti, dar NU OPRESTE in Lugoj

-- Verificam plecarile din Lugoj
SELECT
    t.numar,
    s.nume AS statie,
    o.ora_plecare
FROM orar_trenuri o
JOIN trenuri t ON o.id_tren = t.id
JOIN statii s ON o.id_statie = s.id
WHERE s.nume = 'Lugoj'
     AND t.numar = '1692'
     AND o.ora_plecare IS NOT NULL;
-- Rezultat: zero randuri

-- Verificam sosirile in Lugoj
SELECT
    t.numar,
    s.nume AS statie,
    o.ora_sosire
FROM orar_trenuri o
JOIN trenuri t ON o.id_tren = t.id
JOIN statii s ON o.id_statie = s.id
WHERE s.nume = 'Lugoj'
     AND t.numar = '1692'
     AND o.ora_sosire IS NOT NULL;
-- Rezultat: zero randuri


-- Cautam trenurile care sosesc intr-o statie aleasa,
-- pentru o data solicitata si intr-un interval orar specificat
-- Folosim orarul zilnic fix al trenurilor
-- Afisam numarul trenului, statia, data ceruta si ora sosirii
-- Ordonam rezultatele cronologic

SELECT
    t.numar,
    s.nume AS statie,
    DATE '2026-12-15' AS data_sosirii,
    o.ora_sosire
FROM orar_trenuri o
JOIN trenuri t ON o.id_tren = t.id
JOIN statii s ON o.id_statie = s.id
WHERE s.nume = 'Brasov'
    AND o.ora_sosire BETWEEN '08:00' AND '12:00'
ORDER BY o.ora_sosire ASC;