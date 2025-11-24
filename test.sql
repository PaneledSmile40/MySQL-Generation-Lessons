-- Active: 1758719762748@@127.0.0.1@3306@self_dipendenti_managers
CREATE DATABASE self_dipendenti_managers;

USE self_dipendenti_managers;

CREATE TABLE dipendenti (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    cognome VARCHAR(50) NOT NULL,
    id_manager INT,
    FOREIGN KEY (id_manager) REFERENCES dipendenti (id),
    eta INT NOT NULL
);

INSERT INTO
    dipendenti (
        nome,
        cognome,
        id_manager,
        eta
    )
VALUES ('Lucia', 'Rossi', NULL, 40),
    ('Davide', 'Bianchi', 1, 35),
    ('Giulia', 'Verdi', 1, 25),
    ('Anna', 'Neri', 2, 19),
    ('Paolo', 'Gialli', 2, 30),
    ('Sara', 'Blu', 3, 40);

-- fare una join in cui voglio vedere per ogni record:
-- nome e cognome del dipendente in una sola colonna, id del manager, cognome del manager
SELECT
    CONCAT(d.nome, ' ', d.cognome) as nominativo_dipendente,
    d.id_manager,
    m.cognome AS cognome_manager
FROM dipendenti d
    LEFT JOIN dipendenti m ON d.id_manager = m.id
WHERE
    d.id_manager IS NOT NULL;
-- fare una join con le stesse colonne di prima ma includendo anche lucia (che non ha manager sopra di lei)
SELECT
    CONCAT(d.nome, ' ', d.cognome) as nominativo_dipendente,
    d.id_manager,
    m.cognome AS cognome_manager
FROM dipendenti d
    LEFT JOIN dipendenti m ON d.id_manager = m.id;
-- raggruppando per manager voglio vedere nominativo manager in una sola colonna(nome+cognome), id del manager, il numero di dipendenti  per manager e la media delle loro eta
SELECT
    d.id_manager,
    CONCAT(m.nome, ' ', m.cognome) AS nominativo_manager,
    COUNT(d.id_manager) AS numero_dipendenti,
    ROUND(AVG(d.eta), 1) AS eta_media_dipendenti
FROM dipendenti d
    JOIN dipendenti m ON d.id_manager = m.id
GROUP BY
    d.id_manager,
    m.nome,
    m.cognome;
-- stessa query di prima filtrando per dipendendenti nati prima del 2002
SELECT
    d.id_manager,
    CONCAT(m.nome, ' ', m.cognome) AS nominativo_manager,
    COUNT(d.id_manager) AS numero_dipendenti,
    ROUND(AVG(d.eta), 1) AS eta_media_dipendenti
FROM dipendenti d
    JOIN dipendenti m ON d.id_manager = m.id
WHERE
    d.eta > 23
GROUP BY
    d.id_manager,
    m.nome,
    m.cognome;
-- stessa query di prima considerando solo i raggruppamenti aventi numeri dipendenti <2

SELECT
    d.id_manager,
    CONCAT(m.nome, ' ', m.cognome) AS nominativo_manager,
    COUNT(d.id_manager) AS numero_dipendenti,
    ROUND(AVG(d.eta), 1) AS eta_media_dipendenti
FROM dipendenti d
    JOIN dipendenti m ON d.id_manager = m.id
WHERE
    d.eta > 23
GROUP BY
    d.id_manager,
    m.nome,
    m.cognome
HAVING
    COUNT(d.id_manager) < 2;
-- stessa query di prima considerando solo i raggruppamenti aventi id manager < 3
SELECT
    d.id_manager,
    CONCAT(m.nome, ' ', m.cognome) AS nominativo_manager,
    COUNT(d.id_manager) AS numero_dipendenti,
    ROUND(AVG(d.eta), 1) AS eta_media_dipendenti
FROM dipendenti d
    JOIN dipendenti m ON d.id_manager = m.id
WHERE
    d.eta > 23
    AND d.id_manager < 3
GROUP BY
    d.id_manager,
    m.nome,
    m.cognome
HAVING
    COUNT(d.id_manager) < 2;