-- Cercare i Driver nati tra il ANNO 1992 e il ANNO 1997 
SELECT * FROM drivers
WHERE YEAR(date_born) BETWEEN 1992 AND 1997;

-- Contare i Driver che vengono dalla stessa Nazione
SELECT country, COUNT(*) FROM drivers
GROUP BY country;

-- Contare i Driver nati nello stesso anno
SELECT YEAR(date_born), COUNT(*) FROM drivers
GROUP BY YEAR(date_born);

-- Lista dei Piloti con questo formato "Nome (Numero - BOARD_NAME)"
SELECT CONCAT(name, " (", number, " - ", board_name, ")") AS 'Lista Piloti' FROM drivers;

-- Lista dei Team con questo formato "Nome - Motore"
SELECT CONCAT(name, " - ", engine) AS 'Lista Teams' FROM teams;

-- Contare quante Team usano lo stesso Motore
SELECT engine, COUNT(*) FROM teams
GROUP BY engine;

-- Cercare i Circuiti con il numero MASSIMO e MINIMO di Giri
SELECT * FROM circuits
WHERE laps = (SELECT MAX(laps) FROM circuits)
OR laps = (SELECT MIN(laps) FROM circuits);

-- Cercare i Circuiti con il MASSIMO e MINIMO di Lunghezza
SELECT * FROM circuits
WHERE length = (SELECT MAX(length) FROM circuits)
OR length = (SELECT MIN(length) FROM circuits);

-- Cercare i Circuiti con il MASSIMO e MINIMO di WR_TIME


-- Voglio vedere la somma dei punti per Team per Stagione
SELECT ID_SEASON, teams.name, SUM(POINTS)
FROM teams 
JOIN drivers_stands ON teams.id= drivers_stands.ID_DRIVER_TEAM
GROUP BY ID_SEASON,teams.name
ORDER BY ID_SEASON DESC, SUM(POINTS) DESC;

-- Voglio vedere la somma dei punti per ogni TEAM
SELECT teams.name, SUM(POINTS)
FROM teams 
JOIN drivers_stands ON teams.id= drivers_stands.ID_DRIVER_TEAM
GROUP BY teams.name
ORDER BY SUM(POINTS) DESC;

-- Contare quante Gare al mese, nome in lettere, si svolgono
SELECT month(DATE_RACE) numero_mese, COUNT(DATE_RACE) gare_in_quel_mese FROM races GROUP BY month(DATE_RACE); -- MMMMMMMMMMMMMMMMMMMMHHHH

-- Contare quante Gare all'anno si svolgono
SELECT year(DATE_RACE) anno, COUNT(DATE_RACE) gare_in_quel_anno FROM races GROUP BY year(DATE_RACE); 

-- Voglio vedere la Classifica Piloti del 2022 con i dati di ogni Pilota e del Team per cui corrono
SELECT d.name driver_name, d.board_name, d.number, d.country driver_country, d.date_born, ds.POINTS, t.name team_name, t.country team_country, t.engine FROM drivers d
JOIN drivers_stands ds ON d.id = ds.ID_DRIVER
JOIN teams t ON ds.ID_DRIVER_TEAM = t.id
WHERE ID_SEASON = 2022
ORDER BY POINTS DESC;

-- Voglio vedere la Classifica Team del 2022 con i dati di ogni Team
SELECT name, country, engine, POINTS
FROM teams
JOIN teams_stands ON teams.id = teams_stands.ID_TEAM
ORDER BY POINTS DESC;

-- Voglio vedere il Calendario della Stagione 2023 con Data del GP, il nome del GP, dove si svolge, il Circuito
SELECT  r.DATE_RACE Data_GP, c.country Nome_GP, c.CITY, c.name Circuito
FROM circuits c
JOIN races r ON c.id = r.ID_CIRCUIT
WHERE ID_SEASON = 2023
ORDER BY Data_GP;


-- Voglio vedere del 2022 il nome del GP, quando si e' svolto, Pilota: che ha vinto, che e' partito in Pole, che ha fatto giro veloce
SELECT c.country Nome_GP, d_win.name vincitore, d_pole.name partenza_pole, d_fast.name giro_veloce
FROM circuits c
JOIN races r ON c.ID = r.ID_CIRCUIT
JOIN drivers d_win  ON r.ID_DRIVER_WIN = d_win.id
JOIN drivers d_pole ON r.ID_DRIVER_POLE = d_pole.id
JOIN drivers d_fast ON r.ID_DRIVER_FASTLAP = d_fast.id
WHERE r.ID_SEASON = 2022;

-- Contare il numero di Vittorie del 2022 per ogni pilota
SELECT d.name, COUNT(r.ID_DRIVER_WIN) gare_vinte
FROM races r
RIGHT JOIN drivers d ON r.ID_DRIVER_WIN = d.id
WHERE r.ID_SEASON = 2022 OR r.ID_SEASON IS NULL
GROUP BY d.id, d.name
ORDER BY gare_vinte DESC;

-- Voglio vedere il Pilota con il MASSIMO e MINIMO di Vittorie
WITH vittorie_per_pilota2022 AS (
    SELECT d.name, COUNT(r.ID_DRIVER_WIN) gare_vinte
	FROM races r
	RIGHT JOIN drivers d ON r.ID_DRIVER_WIN = d.id
	WHERE r.ID_SEASON = 2022 OR r.ID_SEASON IS NULL
	GROUP BY d.id, d.name
)
SELECT name, gare_vinte
FROM vittorie_per_pilota2022
WHERE gare_vinte = (SELECT MAX(gare_vinte) FROM vittorie_per_pilota2022)
   OR gare_vinte = (SELECT MIN(gare_vinte) FROM vittorie_per_pilota2022)
ORDER BY gare_vinte DESC;


-- Contare il numero di Pole del 2022 per ogni pilota
SELECT d.name, COUNT(r.ID_DRIVER_POLE) numero_pole
FROM races r
RIGHT JOIN drivers d ON r.ID_DRIVER_POLE = d.id
WHERE r.ID_SEASON = 2022 OR r.ID_SEASON IS NULL
GROUP BY d.id, d.name
ORDER BY numero_pole DESC;

-- Voglio vedere il Pilota con il MASSIMO e MINIMO di Pole
WITH pole_per_pilota2022 AS (
    SELECT d.name, COUNT(r.ID_DRIVER_POLE) numero_pole
	FROM races r
	RIGHT JOIN drivers d ON r.ID_DRIVER_POLE = d.id
	WHERE r.ID_SEASON = 2022 OR r.ID_SEASON IS NULL
	GROUP BY d.id, d.name
)
SELECT name, numero_pole
FROM pole_per_pilota2022
WHERE numero_pole = (SELECT MAX(numero_pole) FROM pole_per_pilota2022)
   OR numero_pole = (SELECT MIN(numero_pole) FROM pole_per_pilota2022)
ORDER BY numero_pole DESC;

-- Contare il numero di Giro veloce per ogni pilota
SELECT d.name, COUNT(r.ID_DRIVER_FASTLAP) numero_pole
FROM races r
RIGHT JOIN drivers d ON r.ID_DRIVER_FASTLAP = d.id
WHERE r.ID_SEASON = 2022 OR r.ID_SEASON IS NULL
GROUP BY d.id, d.name
ORDER BY numero_pole DESC;

-- Voglio vedere il Pilota con il MASSIMO e MINIMO di Giro Veloce
WITH giro_veloce_per_pilota2022 AS (
    SELECT d.name, COUNT(r.ID_DRIVER_FASTLAP) giro_veloce
	FROM races r
	RIGHT JOIN drivers d ON r.ID_DRIVER_FASTLAP = d.id
	WHERE r.ID_SEASON = 2022 OR r.ID_SEASON IS NULL
	GROUP BY d.id, d.name
)
SELECT name, giro_veloce
FROM giro_veloce_per_pilota2022
WHERE giro_veloce = (SELECT MAX(giro_veloce) FROM giro_veloce_per_pilota2022)
   OR giro_veloce = (SELECT MIN(giro_veloce) FROM giro_veloce_per_pilota2022)
ORDER BY giro_veloce DESC;

-- Contare il numero di Ritiri per ogni GP
-- SELECT * FROM race_details;
SELECT d.name, COUNT(rd.END_POS) numero_out
FROM race_details rd
RIGHT JOIN drivers d ON rd.ID_DRIVER = d.id AND END_POS = 'OUT'
GROUP BY d.id, d.name
ORDER BY numero_out DESC;

-- Voglio vedere il Pilota con il MASSIMO e MINIMO di Ritiri
WITH numero_out_per_pilota AS(
	SELECT d.name, COUNT(rd.END_POS) numero_out
	FROM race_details rd
	RIGHT JOIN drivers d ON rd.ID_DRIVER = d.id AND END_POS = 'OUT'
	GROUP BY d.id, d.name
)
SELECT name, numero_out
FROM numero_out_per_pilota
WHERE numero_out = (SELECT MAX(numero_out) FROM numero_out_per_pilota)
   OR numero_out = (SELECT MIN(numero_out) FROM numero_out_per_pilota)
ORDER BY numero_out DESC;

-- Contare il numero di Pit Lane, per ogni GP
SELECT c.NAME nome_circuito, COUNT(rd.START_POS) numero_pitlane
FROM circuits c
JOIN races r ON c.ID = r.ID_CIRCUIT
LEFT JOIN race_details rd ON r.ID = rd.ID_RACE AND rd.START_POS = 'PL' 
GROUP BY c.name, c.id
ORDER BY numero_pitlane DESC;

-- Voglio vedere il Pilota con il MASSIMO e MINIMO di Pit Lane                         
WITH numero_pitlane_per_pilota AS(
	SELECT d.name, COUNT(rd.START_POS) numero_pitlane
	FROM race_details rd
	RIGHT JOIN drivers d ON rd.ID_DRIVER = d.id AND rd.START_POS = 'PL'
	GROUP BY d.id, d.name
)
SELECT name, numero_pitlane
FROM numero_pitlane_per_pilota
WHERE numero_pitlane = (SELECT MAX(numero_pitlane) FROM numero_pitlane_per_pilota)
   OR numero_pitlane = (SELECT MIN(numero_pitlane) FROM numero_pitlane_per_pilota)
ORDER BY numero_pitlane DESC;

-- Contare quante volte ogni Pilota non ha finito la gara
SELECT d.name, COUNT(rd.END_POS) gare_non_finite
FROM race_details rd
RIGHT JOIN drivers d ON rd.ID_DRIVER = d.id AND (END_POS = 'OUT' OR (END_POS IS NULL AND START_POS IS NOT NULL) )
GROUP BY d.id, d.name;

-- Per ogni Gara voglio vedere il PODIO
SELECT 
	c.name circuito,
    c.country paese,
    ID_SEASON anno,
    MAX(CASE WHEN rd.END_POS = 1 THEN d.name END) AS primo,
    MAX(CASE WHEN rd.END_POS = 2 THEN d.name END) AS secondo,
    MAX(CASE WHEN rd.END_POS = 3 THEN d.name END) AS terzo
FROM circuits c
JOIN races r ON c.ID = r.ID_CIRCUIT
JOIN race_details rd ON r.ID = rd.ID_RACE
JOIN drivers d ON rd.ID_DRIVER = d.id
WHERE END_POS IN (1,2,3)
GROUP BY c.ID,circuito,paese,anno
ORDER BY anno DESC, circuito ;

