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
