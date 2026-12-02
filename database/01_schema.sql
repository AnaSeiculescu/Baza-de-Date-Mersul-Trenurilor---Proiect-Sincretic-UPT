CREATE TABLE statii (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nume VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE ranguri_trenuri (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    denumire VARCHAR(50) NOT NULL UNIQUE,
    CONSTRAINT check_rang CHECK (
        denumire IN ('Regio', 'Regio-Expres', 'Inter-City')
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

