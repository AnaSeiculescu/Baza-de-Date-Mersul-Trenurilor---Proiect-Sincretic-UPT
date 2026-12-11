-- ETAPA 7 - INCASARI ZILNICE DIN VANZAREA BILETELOR

-- Inlocuim data de mai jos pentru a calcula incasarile din ziua dorita.
WITH zi_raport AS (
    SELECT DATE '2026-12-10' AS zi
)
SELECT COALESCE(SUM(pret), 0.00) AS incasari_totale
FROM bilete
CROSS JOIN zi_raport
WHERE data_vanzarii >= zi
    AND data_vanzarii < zi + 1;


-- INCASARI LUNARE DIN VANZAREA BILETELOR

-- Schimbam anul si luna in MAKE_DATE(an, luna, 1).
WITH luna_raport AS (
    SELECT MAKE_DATE(2026, 12, 1) AS inceput_luna
)
SELECT COALESCE(SUM(pret), 0.00) AS incasari_totale
FROM bilete
CROSS JOIN luna_raport
WHERE data_vanzarii >= inceput_luna
    AND data_vanzarii < inceput_luna + INTERVAL '1 month';


-- INCASARI DIN VANZAREA BILETELOR PE CATEGORII DE TRENURI

-- Alegem data raportului si folosim 'day' pentru zi sau 'month' pentru luna acelei date.
WITH parametri AS (
    SELECT DATE '2026-12-10' AS data_raport, 'day' AS unitate
),
perioada AS (
    SELECT
        DATE_TRUNC(unitate, data_raport::TIMESTAMP) AS inceput,
        CASE unitate
            WHEN 'day' THEN INTERVAL '1 day'
            WHEN 'month' THEN INTERVAL '1 month'
        END AS durata
    FROM parametri
)
SELECT
    t.categorie,
    COALESCE(SUM(b.pret), 0.00) AS incasari_totale
FROM trenuri t
CROSS JOIN perioada p
LEFT JOIN bilete b ON b.id_tren = t.id
    AND b.data_vanzarii >= p.inceput
    AND b.data_vanzarii < p.inceput + p.durata
GROUP BY t.categorie
ORDER BY t.categorie;


-- VERIFICAREA RAPOARTELOR CU BILETELE DEMONSTRATIVE

-- Rulam schema, datele demonstrative si 06_bilete.sql intr-o baza de test.
-- Valorile de mai jos sunt preturile cunoscute din 06_bilete.sql.
WITH bilete_demo (numar_tren, data_vanzarii, pret_asteptat) AS (
    VALUES
        ('1692', TIMESTAMP '2026-12-09 10:30:00', 63.00),
        ('1694', TIMESTAMP '2026-12-09 11:00:00', 12.00),
        ('1740', TIMESTAMP '2026-12-10 09:15:00', 312.00),
        ('P201', TIMESTAMP '2026-12-10 14:20:00', 348.75)
)
SELECT
    d.numar_tren,
    t.categorie,
    d.data_vanzarii,
    d.pret_asteptat,
    b.pret AS pret_inregistrat,
    b.pret IS NOT DISTINCT FROM d.pret_asteptat AS pret_corect
FROM bilete_demo d
LEFT JOIN trenuri t ON t.numar = d.numar_tren
LEFT JOIN bilete b ON b.id_tren = t.id
    AND b.data_vanzarii = d.data_vanzarii
ORDER BY d.data_vanzarii;

-- Comparam incasari_totale din rapoartele de mai sus cu sumele adunate manual.
-- Raport zilnic pentru 2026-12-10: 312.00 + 348.75 = 660.75 lei.
-- Raport lunar pentru decembrie 2026: 63.00 + 12.00 + 312.00 + 348.75 = 735.75 lei.
-- Pe categorii, pentru 2026-12-10 cu 'day': CFR 312.00 lei, PRIVAT 348.75 lei.
-- Pe categorii, pentru decembrie 2026 cu 'month':
-- CFR 63.00 + 12.00 + 312.00 = 387.00 lei, PRIVAT 348.75 lei.
