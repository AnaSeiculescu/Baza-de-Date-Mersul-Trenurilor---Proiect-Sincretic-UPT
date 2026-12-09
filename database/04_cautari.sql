-- CAUTARI SI LISTARI DE TRENURI


-- Cautam toate trenurile care au categoria CFR
SELECT * FROM trenuri
WHERE categorie = 'CFR';

-- Cautam toate trenurile care au categoria PRIVAT
SELECT * FROM trenuri
WHERE categorie = 'PRIVAT';


-- Cautam un tren existent, care are numarul 1692
SELECT * FROM trenuri
WHERE numar = '1692';
-- Coloana numar are constrangere UNIQUE, deci un numar de tren poate identifica cel mult o inregistrare din tabelul trenuri

-- Cautam un tren inexistent, dupa numarul 9999
SELECT * FROM trenuri
WHERE numar = '9999';
-- Nu exista nicio potrivire si interogarea returneaza un tabel gol (nu o eroare)


-- Afisam trenurile cu rangul si ruta lor
-- Folosim JOIN pentru a combina informatii din 3 tabele: trenuri, ranguri_trenuri si rute
SELECT
    t.numar,
    t.categorie,
    rt.denumire AS rang,
    r.denumire AS ruta
FROM trenuri t
JOIN ranguri_trenuri rt ON t.id_rang = rt.id
JOIN rute r ON t.id_ruta = r.id;