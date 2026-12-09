-- INTRODUCEREA DATELOR DEMONSTRATIVE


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


-- ORAR_TRENURI:

-- RUTA 1: Timisoara Nord -> Bucuresti Nord

-- Tren 1692 - CFR, Regio-Express
INSERT INTO orar_trenuri
(id_tren, id_ruta, id_statie, ora_sosire, ora_plecare)
VALUES
    (1, 1, 1, NULL, '07:00'),       -- Timisoara Nord
    (1, 1, 3, '09:00', '09:05'),    -- Caransebes
    (1, 1, 6, '12:30', '12:35'),    -- Craiova
    (1, 1, 8, '16:00', NULL);       -- Bucuresti Nord

-- Tren 1694 - CFR, Regio
INSERT INTO orar_trenuri
(id_tren, id_ruta, id_statie, ora_sosire, ora_plecare)
VALUES
    (2, 1, 1, NULL, '06:00'),
    (2, 1, 2, '07:00', '07:05'),
    (2, 1, 3, '07:50', '07:55'),
    (2, 1, 4, '09:40', '09:45'),
    (2, 1, 5, '10:30', '10:35'),
    (2, 1, 6, '11:10', '11:15'),
    (2, 1, 7, '13:40', '13:45'),
    (2, 1, 8, '15:30', NULL);

-- Tren P101 - PRIVAT, Regio
INSERT INTO orar_trenuri
(id_tren, id_ruta, id_statie, ora_sosire, ora_plecare)
VALUES
    (3, 1, 1, NULL, '09:00'),
    (3, 1, 2, '10:00', '10:05'),
    (3, 1, 3, '10:50', '10:55'),
    (3, 1, 4, '12:40', '12:45'),
    (3, 1, 5, '13:30', '13:35'),
    (3, 1, 6, '14:10', '14:15'),
    (3, 1, 7, '16:40', '16:45'),
    (3, 1, 8, '18:30', NULL);


-- RUTA 2: Bucuresti Nord -> Timisoara Nord

-- Tren 1693 - CFR, Regio-Express
INSERT INTO orar_trenuri
(id_tren, id_ruta, id_statie, ora_sosire, ora_plecare)
VALUES
    (4, 2, 8, NULL, '07:30'),
    (4, 2, 6, '10:45', '10:50'),
    (4, 2, 3, '14:15', '14:20'),
    (4, 2, 1, '16:15', NULL);

-- Tren 1695 - CFR, Regio
INSERT INTO orar_trenuri
(id_tren, id_ruta, id_statie, ora_sosire, ora_plecare)
VALUES
    (5, 2, 8, NULL, '06:00'),
    (5, 2, 7, '07:45', '07:50'),
    (5, 2, 6, '10:15', '10:20'),
    (5, 2, 5, '10:45', '10:50'),
    (5, 2, 4, '11:35', '11:40'),
    (5, 2, 3, '13:30', '13:35'),
    (5, 2, 2, '14:20', '14:25'),
    (5, 2, 1, '15:20', NULL);

-- Tren P102 - PRIVAT, Regio
INSERT INTO orar_trenuri
(id_tren, id_ruta, id_statie, ora_sosire, ora_plecare)
VALUES
    (6, 2, 8, NULL, '08:00'),
    (6, 2, 7, '09:45', '09:50'),
    (6, 2, 6, '12:15', '12:20'),
    (6, 2, 5, '12:45', '12:50'),
    (6, 2, 4, '13:35', '13:40'),
    (6, 2, 3, '15:30', '15:35'),
    (6, 2, 2, '16:20', '16:25'),
    (6, 2, 1, '17:20', NULL);


-- RUTA 3: Timisoara Nord -> Brasov

-- Tren 1740 - CFR, Inter-City
INSERT INTO orar_trenuri
(id_tren, id_ruta, id_statie, ora_sosire, ora_plecare)
VALUES
    (7, 3, 1, NULL, '07:00'),
    (7, 3, 9, '08:00', '08:05'),
    (7, 3, 13, '12:00', '12:05'),
    (7, 3, 14, '14:20', NULL);

-- Tren P201 - PRIVAT, Inter-City
INSERT INTO orar_trenuri
(id_tren, id_ruta, id_statie, ora_sosire, ora_plecare)
VALUES
    (8, 3, 1, NULL, '08:30'),
    (8, 3, 9, '09:30', '09:35'),
    (8, 3, 13, '13:30', '13:35'),
    (8, 3, 14, '15:50', NULL);


-- RUTA 4: Brasov -> Timisoara Nord

-- Tren 1741 - CFR, Inter-City
INSERT INTO orar_trenuri
(id_tren, id_ruta, id_statie, ora_sosire, ora_plecare)
VALUES
    (9, 4, 14, NULL, '07:00'),
    (9, 4, 13, '09:20', '09:25'),
    (9, 4, 9, '13:20', '13:25'),
    (9, 4, 1, '14:20', NULL);

-- Tren P202 - PRIVAT, Inter-City
INSERT INTO orar_trenuri
(id_tren, id_ruta, id_statie, ora_sosire, ora_plecare)
VALUES
    (10, 4, 14, NULL, '09:00'),
    (10, 4, 13, '11:20', '11:25'),
    (10, 4, 9, '15:20', '15:25'),
    (10, 4, 1, '16:20', NULL);


-- RUTA 5: Arad -> Bucuresti Nord

-- Tren 1820 - CFR, Regio
INSERT INTO orar_trenuri
(id_tren, id_ruta, id_statie, ora_sosire, ora_plecare)
VALUES
    (11, 5, 9, NULL, '05:30'),
    (11, 5, 10, '07:20', '07:25'),
    (11, 5, 11, '07:45', '07:50'),
    (11, 5, 12, '09:00', '09:05'),
    (11, 5, 13, '10:15', '10:20'),
    (11, 5, 14, '12:50', '12:55'),
    (11, 5, 15, '14:30', '14:35'),
    (11, 5, 8, '15:40', NULL);


-- RUTA 6: Bucuresti Nord -> Arad

-- Tren 1821 - CFR, Regio
INSERT INTO orar_trenuri
(id_tren, id_ruta, id_statie, ora_sosire, ora_plecare)
VALUES
    (12, 6, 8, NULL, '06:00'),
    (12, 6, 15, '07:10', '07:15'),
    (12, 6, 14, '08:50', '08:55'),
    (12, 6, 13, '11:25', '11:30'),
    (12, 6, 12, '12:40', '12:45'),
    (12, 6, 11, '13:55', '14:00'),
    (12, 6, 10, '14:20', '14:25'),
    (12, 6, 9, '16:10', NULL);


INSERT INTO tren_tip_loc (id_tren, id_tip_loc, numar_locuri)
VALUES
    -- Tren 1692 - CFR, Regio-Express
    (1, 1, 40),
    (1, 2, 120),

    -- Tren 1694 - CFR, Regio
    (2, 2, 150),

    -- Tren P101 - PRIVAT, Regio
    (3, 2, 100),

    -- Tren 1693 - CFR, Regio-Express
    (4, 1, 40),
    (4, 2, 120),

    -- Tren 1695 - CFR, Regio
    (5, 2, 150),

    -- Tren P102 - PRIVAT, Regio
    (6, 2, 100),

    -- Tren 1740 - CFR, Inter-City
    (7, 1, 40),
    (7, 2, 100),
    (7, 3, 30),

    -- Tren P201 - PRIVAT, Inter-City
    (8, 1, 30),
    (8, 2, 80),
    (8, 3, 20),

    -- Tren 1741 - CFR, Inter-City
    (9, 1, 40),
    (9, 2, 100),
    (9, 3, 30),

    -- Tren P202 - PRIVAT, Inter-City
    (10, 1, 30),
    (10, 2, 80),
    (10, 3, 20),

    -- Tren 1820 - CFR, Regio
    (11, 2, 150),

    -- Tren 1821 - CFR, Regio
    (12, 2, 150);


INSERT INTO tarife (id_rang, id_tip_loc, pret_km)
VALUES
    -- Regio
    (1, 1, 0.30),
    (1, 2, 0.20),
    (1, 3, 0.45),

    -- Regio-Express
    (2, 1, 0.45),
    (2, 2, 0.30),
    (2, 3, 0.60),

    -- Inter-City
    (3, 1, 0.60),
    (3, 2, 0.40),
    (3, 3, 0.75);