-- OPERATII SQL ASUPRA DATELOR


INSERT INTO statii (nume)
VALUES
    ('Statie Test');


UPDATE statii
SET nume = 'Statie Modificata'
WHERE nume = 'Statie Test';

SELECT * FROM statii
WHERE nume = 'Statie Modificata';


DELETE FROM statii
WHERE nume = 'Statie Modificata';

SELECT * FROM statii
WHERE nume = 'Statie Modificata';



-- Testam constrangerile PK (primary key), FK (foreign key), UNIQUE si CHECK

-- Testam constrangerea UNIQUE - incercam sa introducem o statie existenta
INSERT INTO statii (nume)
VALUES ('Timisoara Nord');
-- Rezultat: PostgreSQL respinge inserarea pentru ca nume trebuie sa fie unic:
-- ERROR:  duplicate key value violates unique constraint "statii_nume_key"


-- Testam constrangerea FOREIGN KEY - incercam sa introducem o ruta care foloseste un ID de statie inexistent
INSERT INTO rute (
    denumire,
    id_statie_plecare,
    id_statie_sosire
)
VALUES ('Ruta Test', -1, -2);
-- Rezultat: eroare de cheie straina, pentru ca id-urile -1 si -2 nu exista:
-- ERROR:  insert or update on table "rute" violates foreign key constraint "rute_id_statie_plecare_fkey"
-- Key (id_statie_plecare)=(-1) is not present in table "statii"
-- SQL state: 23503


-- Testam constrangerea CHECK pentru categorie - incercam sa introducem un tren cu o categorie nepermisa
INSERT INTO trenuri (
    numar,
    categorie,
    id_rang,
    id_ruta
)
VALUES ('TEST001', 'METROU', 1, 1);
-- Rezultat: PostgreSQL respinge categoria METROU pentru ca sunt permise numai CFR si PRIVAT:
-- ERROR:  new row for relation "trenuri" violates check constraint "check_categorie"
-- SQL state: 23514


-- Testam constrangerea CHECK pentru pret - incercam sa introducem un bilet cu pret negativ
INSERT INTO bilete (
    id_tren,
    id_statie_urcare,
    id_statie_coborare,
    id_tip_loc,
    data_calatoriei,
    data_vanzarii,
    pret
)
VALUES (
    1, 1, 8, 2,
    '2026-12-10',
    '2026-12-08 12:00:00',
    -50.00
);
-- Rezultat: eroare provocata de constrangerea check_pret_pozitiv:
-- ERROR:  new row for relation "bilete" violates check constraint "check_pret_pozitiv"
-- SQL state: 23514


-- Testam constrangerea PRIMARY KEY - incercam sa introducem o statie cu ID existent
INSERT INTO statii (id, nume)
OVERRIDING SYSTEM VALUE
VALUES (1, 'Statie PK Test');
-- Rezultat: PostgreSQL respinge inserarea cu o eroare de tip duplicate key value:
-- ERROR:  duplicate key value violates unique constraint "statii_pkey"
-- SQL state: 23505