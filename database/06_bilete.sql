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