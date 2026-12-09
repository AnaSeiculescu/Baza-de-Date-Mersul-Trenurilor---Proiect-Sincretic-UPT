-- CREAREA STRUCTURII BAZEI DE DATE


CREATE TABLE statii (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nume VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE ranguri_trenuri (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    denumire VARCHAR(50) NOT NULL UNIQUE,
    CONSTRAINT check_rang CHECK (
        denumire IN ('Regio', 'Regio-Express', 'Inter-City')
    )
);

CREATE TABLE tipuri_locuri (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    denumire VARCHAR(50) NOT NULL UNIQUE,
    CONSTRAINT check_tip_loc CHECK (
        denumire IN ('Clasa I', 'Clasa II', 'Cuseta')
    )
);

CREATE TABLE rute (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    denumire VARCHAR(100) NOT NULL UNIQUE,
    id_statie_plecare INTEGER NOT NULL,
    id_statie_sosire INTEGER NOT NULL,

    FOREIGN KEY (id_statie_plecare) REFERENCES statii(id),
    FOREIGN KEY (id_statie_sosire) REFERENCES statii(id),

    -- Nu permitem ca o ruta sa inceapa si sa se termine in aceeasi statie
    CONSTRAINT check_statii_diferite CHECK (
        id_statie_plecare <> id_statie_sosire
    )
);

CREATE TABLE statii_rute (
    id_ruta INTEGER NOT NULL,
    id_statie INTEGER NOT NULL,
    ordine INTEGER NOT NULL,
    km_de_la_start INTEGER NOT NULL,

    -- Impiedicam aceeasi statie sa apara de 2 ori pe aceeasi ruta
    PRIMARY KEY (id_ruta, id_statie),

    FOREIGN KEY (id_ruta) REFERENCES rute(id),
    FOREIGN KEY (id_statie) REFERENCES statii(id),

    -- Impiedicam 2 statii sa ocupe aceeasi pozitie pe aceeasi ruta
    UNIQUE (id_ruta, ordine),

    CONSTRAINT check_ordine CHECK (ordine > 0),
    CONSTRAINT check_km CHECK (km_de_la_start >= 0)
);

CREATE TABLE trenuri (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    numar VARCHAR(20) NOT NULL UNIQUE,
    -- Două inregistrari din trenuri nu pot avea acelasi numar, chiar dacă circula pe rute diferite

    categorie VARCHAR(10) NOT NULL,
    id_rang INTEGER NOT NULL,
    id_ruta INTEGER NOT NULL,

    CONSTRAINT check_categorie CHECK (
        categorie IN ('CFR', 'PRIVAT')
    ),

    CONSTRAINT unique_tren_ruta UNIQUE (id, id_ruta),

    FOREIGN KEY (id_rang) REFERENCES ranguri_trenuri(id),
    FOREIGN KEY (id_ruta) REFERENCES rute(id)
);

CREATE TABLE tren_tip_loc (
    id_tren INTEGER NOT NULL,
    id_tip_loc INTEGER NOT NULL,
    numar_locuri INTEGER NOT NULL,

    PRIMARY KEY (id_tren, id_tip_loc),

    FOREIGN KEY (id_tren) REFERENCES trenuri(id),
    FOREIGN KEY (id_tip_loc) REFERENCES tipuri_locuri(id),

    CONSTRAINT check_nr_loc_pozitiv CHECK (numar_locuri > 0)
);

CREATE TABLE tarife (
    id_rang INTEGER NOT NULL,
    id_tip_loc INTEGER NOT NULL,
    pret_km NUMERIC(10, 2) NOT NULL,

    PRIMARY KEY (id_rang, id_tip_loc),

    FOREIGN KEY (id_rang) REFERENCES ranguri_trenuri(id),
    FOREIGN KEY (id_tip_loc) REFERENCES tipuri_locuri(id),

    CONSTRAINT check_tarif_pozitiv CHECK (pret_km > 0)
);

CREATE TABLE orar_trenuri (
    id_tren INTEGER NOT NULL,
    id_ruta INTEGER NOT NULL,
    id_statie INTEGER NOT NULL,
    ora_sosire TIME,
    ora_plecare TIME,

    -- Nu permitem aceeasi oprire de doua ori pentru acelasi tren
    PRIMARY KEY (id_tren, id_ruta, id_statie),

    -- Verificam ca ruta din orar este ruta atribuita trenului
    FOREIGN KEY (id_tren, id_ruta)
        REFERENCES trenuri(id, id_ruta),

    -- Verificam ca statia apartine rutei respective
    FOREIGN KEY (id_ruta, id_statie)
        REFERENCES statii_rute(id_ruta, id_statie),

    -- Prima statie nu are ora de sosire, iar ultima nu are ora de plecare
    -- Dar cel putin una dintre ore trebuie completata
    CONSTRAINT check_ore CHECK (
        ora_sosire IS NOT NULL OR ora_plecare IS NOT NULL
    )
);

CREATE TABLE bilete (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_tren INTEGER NOT NULL,
    id_statie_urcare INTEGER NOT NULL,
    id_statie_coborare INTEGER NOT NULL,
    id_tip_loc INTEGER NOT NULL,
    data_calatoriei DATE NOT NULL,
    data_vanzarii TIMESTAMP NOT NULL,
    pret NUMERIC(10, 2) NOT NULL,

    FOREIGN KEY (id_tren) REFERENCES trenuri(id),
    FOREIGN KEY (id_statie_urcare) REFERENCES statii(id),
    FOREIGN KEY (id_statie_coborare) REFERENCES statii(id),
    FOREIGN KEY (id_tip_loc) REFERENCES tipuri_locuri(id),

    CONSTRAINT check_pret_pozitiv CHECK (pret > 0)
);