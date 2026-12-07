INSERT INTO ranguri_trenuri (denumire)
VALUES
    ('Regio'),
    ('Regio-Express'),
    ('Inter-City');


INSERT INTO tipuri_locuri (denumire)
VALUES
    ('Clasa I'),
    ('Clasa II'),
    ('Cuseta');


INSERT INTO statii (nume)
VALUES
    ('Timisoara Nord'),
    ('Lugoj'),
    ('Caransebes'),
    ('Drobeta Turnu Severin'),
    ('Filiasi'),
    ('Craiova'),
    ('Rosiori Nord'),
    ('Bucuresti Nord'),
    ('Arad'),
    ('Deva'),
    ('Simeria'),
    ('Alba Iulia'),
    ('Sibiu'),
    ('Brasov'),
    ('Ploiesti Vest'),
    ('Cluj-Napoca'),
    ('Oradea'),
    ('Iasi'),
    ('Constanta'),
    ('Pitesti');


INSERT INTO rute (denumire, id_statie_plecare, id_statie_sosire)
VALUES
    ('Timisoara Nord - Bucuresti Nord', 1, 8),
    ('Bucuresti Nord - Timisoara Nord', 8, 1),

    ('Timisoara Nord - Brasov', 1, 14),
    ('Brasov - Timisoara Nord', 14, 1),

    ('Arad - Bucuresti Nord', 9, 8),
    ('Bucuresti Nord - Arad', 8, 9);


-- Ruta 1: Timisoara Nord -> Bucuresti Nord
INSERT INTO statii_rute (id_ruta, id_statie, ordine, km_de_la_start)
VALUES
    (1, 1, 1, 0),     -- Timisoara Nord
    (1, 2, 2, 60),    -- Lugoj
    (1, 3, 3, 105),   -- Caransebes
    (1, 4, 4, 235),   -- Drobeta Turnu Severin
    (1, 5, 5, 290),   -- Filiasi
    (1, 6, 6, 315),   -- Craiova
    (1, 7, 7, 450),   -- Rosiori Nord
    (1, 8, 8, 560);   -- Bucuresti Nord


-- Ruta 2: Bucuresti Nord -> Timisoara Nord (statiile de mai sus in ordine inversa)
INSERT INTO statii_rute (id_ruta, id_statie, ordine, km_de_la_start)
VALUES
    (2, 8, 1, 0),     -- Bucuresti Nord
    (2, 7, 2, 110),   -- Rosiori Nord
    (2, 6, 3, 245),   -- Craiova
    (2, 5, 4, 270),   -- Filiasi
    (2, 4, 5, 325),   -- Drobeta Turnu Severin
    (2, 3, 6, 455),   -- Caransebes
    (2, 2, 7, 500),   -- Lugoj
    (2, 1, 8, 560);   -- Timisoara Nord


-- Ruta 3: Timisoara Nord -> Brasov
INSERT INTO statii_rute (id_ruta, id_statie, ordine, km_de_la_start)
VALUES
    (3, 1, 1, 0),     -- Timisoara Nord
    (3, 9, 2, 55),    -- Arad
    (3, 10, 3, 205),  -- Deva
    (3, 11, 4, 220),  -- Simeria
    (3, 12, 5, 300),  -- Alba Iulia
    (3, 13, 6, 375),  -- Sibiu
    (3, 14, 7, 520);  -- Brasov


-- Ruta 4: Brasov -> Timisoara Nord (statiile de mai sus in ordine inversa)
INSERT INTO statii_rute (id_ruta, id_statie, ordine, km_de_la_start)
VALUES
    (4, 14, 1, 0),
    (4, 13, 2, 145),
    (4, 12, 3, 220),
    (4, 11, 4, 300),
    (4, 10, 5, 315),
    (4, 9, 6, 465),
    (4, 1, 7, 520);


-- Ruta 5: Arad -> Bucuresti Nord
INSERT INTO statii_rute (id_ruta, id_statie, ordine, km_de_la_start)
VALUES
    (5, 9, 1, 0),     -- Arad
    (5, 10, 2, 150),  -- Deva
    (5, 11, 3, 165),  -- Simeria
    (5, 12, 4, 245),  -- Alba Iulia
    (5, 13, 5, 320),  -- Sibiu
    (5, 14, 6, 465),  -- Brasov
    (5, 15, 7, 570),  -- Ploiesti Vest
    (5, 8, 8, 635);   -- Bucuresti Nord


-- Ruta 6: Bucuresti Nord -> Arad (statiile de mai sus in ordine inversa)
INSERT INTO statii_rute (id_ruta, id_statie, ordine, km_de_la_start)
VALUES
    (6, 8, 1, 0),
    (6, 15, 2, 65),
    (6, 14, 3, 170),
    (6, 13, 4, 315),
    (6, 12, 5, 390),
    (6, 11, 6, 470),
    (6, 10, 7, 485),
    (6, 9, 8, 635);


INSERT INTO trenuri (numar, categorie, id_rang, id_ruta)
VALUES
    -- Ruta 1: Timisoara Nord -> Bucuresti Nord
    ('1692', 'CFR', 2, 1),
    ('1694', 'CFR', 1, 1),
    ('P101', 'PRIVAT', 1, 1),

    -- Ruta 2: Bucuresti Nord -> Timisoara Nord
    ('1693', 'CFR', 2, 2),
    ('1695', 'CFR', 1, 2),
    ('P102', 'PRIVAT', 1, 2),

    -- Ruta 3: Timisoara Nord -> Brasov
    ('1740', 'CFR', 3, 3),
    ('P201', 'PRIVAT', 3, 3),

    -- Ruta 4: Brasov -> Timisoara Nord
    ('1741', 'CFR', 3, 4),
    ('P202', 'PRIVAT', 3, 4),

    -- Ruta 5: Arad -> Bucuresti Nord
    ('1820', 'CFR', 1, 5),

    -- Ruta 6: Bucuresti Nord -> Arad
    ('1821', 'CFR', 1, 6);