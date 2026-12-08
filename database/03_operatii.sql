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