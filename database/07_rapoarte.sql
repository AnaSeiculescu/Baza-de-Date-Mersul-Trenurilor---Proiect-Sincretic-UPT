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
