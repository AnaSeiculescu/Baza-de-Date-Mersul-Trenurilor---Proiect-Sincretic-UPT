-- AFISAREA PLECARILOR SI SOSIRILOR


-- Cautam toate trenurile care pleaca dintr-o statie aleasa, inclusiv trenurile care opresc acolo pe parcurs
-- Excludem trenurile care doar sosesc aici si nu mai pleaca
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