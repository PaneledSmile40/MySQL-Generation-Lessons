-- 1 compagnia -> N voli
-- 1 aeroporto -> N gate
-- da un aeroporto partono/arrivano molti voli
-- N voli presi da N passeggeri - la tabella biglietto
-- semplifica la relazione e definisce due relazioni 1 a N
-- 1 volo N biglietti
-- 1 passeggero N biglietti

-- creare la tabella compagnia PK
-- creare la tabella aeroporto PK 
-- creare la tabella gate PK, FK aeroporto
-- creare la tabella voli PK, FK compagnia,FK aeropoto P, FK aeroporto D, FK gate
-- creare la tabella passeggeri PK
-- creare la tabella biglietti PK, FK volo, FK passeggero T ASSOCIATIVA
DROP DATABASE IF EXISTS ;
CREATE DATABASE ;
USE ;

-- 1) Compagnie: 1 airline -> N flights
CREATE TABLE airline (
  airline_id   BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  iata_code    CHAR(2)  NOT NULL,
  name         VARCHAR(120) NOT NULL,
  country      VARCHAR(80),
  UNIQUE KEY uk_airline_iata (iata_code)
  -- significa che la colonna iata_code (il codice IATA a 2 lettere di una compagnia aerea) 
  -- deve essere univoca: non possono esistere due righe con lo stesso valore in iata_code.
  -- in questo modo assegno un nome così da:
  -- se c'è un errore compare il nome ed è più comprensibile
  -- modificarlo o eliminarlo se un giorno si vuole cancellare o ricreare quella chiave
);

-- 2) Aeroporti: 1 airport -> N gates, N departures/arrivals (via flights)
CREATE TABLE airport (
  airport_id   BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  iata_code    CHAR(3)  NOT NULL, -- codice identificativo es.
  name         VARCHAR(150) NOT NULL,
  city         VARCHAR(100),
  country      VARCHAR(80),
  tz_name      VARCHAR(60)  NOT NULL, -- es: 'Europe/Rome'
  UNIQUE KEY uk_airport_iata (iata_code)
);

-- 3) Gate: 1 airport -> N gates
CREATE TABLE gate (
  gate_id      BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  airport_id   BIGINT UNSIGNED NOT NULL,
  code         VARCHAR(10) NOT NULL,     -- es: A12
  is_international BOOLEAN NOT NULL DEFAULT 0,
  FOREIGN KEY (airport_id) REFERENCES airport(airport_id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  UNIQUE KEY uk_gate (airport_id, code)
) ;

-- 4) Voli (istanza del giorno): 
--    1 airline -> N flights, 1 gate -> N flights, 
--    1 airport -> N departing flights (origin), 1 airport -> N arriving flights (dest)
CREATE TABLE flight (
  flight_id        BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  airline_id       BIGINT UNSIGNED NOT NULL,
  flight_number    VARCHAR(8)  NOT NULL,     -- es: AZ203
  origin_airport_id BIGINT UNSIGNED NOT NULL,
  dest_airport_id   BIGINT UNSIGNED NOT NULL,
  gate_id          BIGINT UNSIGNED,          -- gate di imbarco (facoltativo)
  scheduled_dep_utc DATETIME NOT NULL,
  scheduled_arr_utc DATETIME NOT NULL,
  status           ENUM('SCHEDULED','BOARDING','DEPARTED','LANDED','CANCELLED','DELAYED') 
                   NOT NULL DEFAULT 'SCHEDULED',
  FOREIGN KEY (airline_id)        REFERENCES airline(airline_id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  FOREIGN KEY (origin_airport_id) REFERENCES airport(airport_id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  FOREIGN KEY (dest_airport_id)   REFERENCES airport(airport_id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  FOREIGN KEY (gate_id)           REFERENCES gate(gate_id)
    ON UPDATE CASCADE ON DELETE SET NULL,
  KEY idx_flight_airline_time (airline_id, scheduled_dep_utc),
  KEY idx_flight_origin_time (origin_airport_id, scheduled_dep_utc),
  KEY idx_flight_status (status)
);

-- 5) Passeggeri: 1 passenger -> N tickets
CREATE TABLE passenger (
  passenger_id   BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  first_name     VARCHAR(60) NOT NULL,
  last_name      VARCHAR(60) NOT NULL,
  dob            DATE,
  document_no    VARCHAR(40),
  nationality    VARCHAR(60),
  email          VARCHAR(120),
  phone          VARCHAR(40),
  UNIQUE KEY uk_passenger_doc (document_no)
);

-- 6) Biglietti: 1 flight -> N tickets; 1 passenger -> N tickets
CREATE TABLE ticket (
  ticket_id      BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  ticket_no      VARCHAR(20) NOT NULL,         -- es: 055-1234567890
  flight_id      BIGINT UNSIGNED NOT NULL,
  passenger_id   BIGINT UNSIGNED NOT NULL,
  fare_class     CHAR(1) NOT NULL,             -- Y/J/F/...
  cabin_class    ENUM('ECONOMY','PREMIUM_ECO','BUSINESS','FIRST') NOT NULL DEFAULT 'ECONOMY',
  seat_number    VARCHAR(5),                    -- es: 12A
  price_amount   DECIMAL(10,2) NOT NULL,
  price_currency CHAR(3) NOT NULL DEFAULT 'EUR',
  status         ENUM('ISSUED','VOID','REFUNDED') NOT NULL DEFAULT 'ISSUED',
  FOREIGN KEY (flight_id)    REFERENCES flight(flight_id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  FOREIGN KEY (passenger_id) REFERENCES passenger(passenger_id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  UNIQUE KEY uk_ticket_no (ticket_no),
  KEY idx_ticket_flight (flight_id),
  KEY idx_ticket_passenger (passenger_id)
) ;

-- 7) Bagagli: 1 ticket -> N baggage
CREATE TABLE baggage (
  bag_id        BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  ticket_id     BIGINT UNSIGNED NOT NULL,
  tag_code      VARCHAR(20) NOT NULL,        -- es: 005 AZ 123456
  weight_kg     DECIMAL(5,2),
  is_oversize   BOOLEAN NOT NULL DEFAULT 0,
  FOREIGN KEY (ticket_id) REFERENCES ticket(ticket_id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  UNIQUE KEY uk_bag_tag (tag_code),
  KEY idx_bag_ticket (ticket_id)
) ;


INSERT INTO airline (iata_code, name, country) VALUES
('AZ','ITA Airways','Italy'),
('DL','Delta Air Lines','USA'),
('LH','Lufthansa','Germany'),
('AF','Air France','France');

INSERT INTO airport (iata_code, name, city, country, tz_name) VALUES
('FCO','Leonardo da Vinci - Fiumicino','Rome','Italy','Europe/Rome'),
('MXP','Malpensa','Milan','Italy','Europe/Rome'),
('BOS','Logan International','Boston','USA','America/New_York'),
('JFK','John F. Kennedy International','New York','USA','America/New_York'),
('CDG','Charles de Gaulle','Paris','France','Europe/Paris'),
('FRA','Frankfurt Main','Frankfurt','Germany','Europe/Berlin');

-- Gate a FCO
INSERT INTO gate (airport_id, code, is_international)
SELECT airport_id, 'A12', 1 FROM airport WHERE iata_code='FCO';
INSERT INTO gate (airport_id, code, is_international)
SELECT airport_id, 'B22', 1 FROM airport WHERE iata_code='FCO';

-- Gate a BOS
INSERT INTO gate (airport_id, code, is_international)
SELECT airport_id, 'C15', 1 FROM airport WHERE iata_code='BOS';

-- Gate a JFK
INSERT INTO gate (airport_id, code, is_international)
SELECT airport_id, 'D07', 1 FROM airport WHERE iata_code='JFK';


INSERT INTO passenger (first_name,last_name,dob,document_no,nationality,email,phone) VALUES
('Marco','Rossi','1985-03-12','X1234567','Italy','marco.rossi@email.com','+393331234567'),
('Anna','Bianchi','1990-11-05','Y7654321','Italy','anna.bianchi@email.com','+393339876543'),
('John','Smith','1978-07-21','P9876543','USA','john.smith@email.com','+16175551234'),
('Emily','Johnson','1995-01-14','Q1122334','USA','emily.johnson@email.com','+16176662345'),
('Hans','Müller','1982-04-30','D4455667','Germany','hans.mueller@email.com','+491512345678');

-- AZ203 FCO -> BOS
INSERT INTO flight (airline_id, flight_number, origin_airport_id, dest_airport_id, gate_id,
                    scheduled_dep_utc, scheduled_arr_utc, status)
VALUES (
 (SELECT airline_id FROM airline WHERE iata_code='AZ'),
 'AZ203',
 (SELECT airport_id FROM airport WHERE iata_code='FCO'),
 (SELECT airport_id FROM airport WHERE iata_code='BOS'),
 (SELECT gate_id FROM gate JOIN airport USING(airport_id) WHERE airport.iata_code='FCO' AND gate.code='A12'),
 '2025-09-26 04:00:00','2025-09-26 09:00:00','SCHEDULED');

-- DL101 JFK -> MXP
INSERT INTO flight (airline_id, flight_number, origin_airport_id, dest_airport_id, gate_id,
                    scheduled_dep_utc, scheduled_arr_utc, status)
VALUES (
 (SELECT airline_id FROM airline WHERE iata_code='DL'),
 'DL101',
 (SELECT airport_id FROM airport WHERE iata_code='JFK'),
 (SELECT airport_id FROM airport WHERE iata_code='MXP'),
 (SELECT gate_id FROM gate JOIN airport USING(airport_id) WHERE airport.iata_code='JFK' AND gate.code='D07'),
 '2025-09-27 22:00:00','2025-09-28 06:00:00','SCHEDULED');

-- LH400 FRA -> JFK
INSERT INTO flight (airline_id, flight_number, origin_airport_id, dest_airport_id, gate_id,
                    scheduled_dep_utc, scheduled_arr_utc, status)
VALUES (
 (SELECT airline_id FROM airline WHERE iata_code='LH'),
 'LH400',
 (SELECT airport_id FROM airport WHERE iata_code='FRA'),
 (SELECT airport_id FROM airport WHERE iata_code='JFK'),
 NULL,
 '2025-09-28 10:00:00','2025-09-28 13:00:00','SCHEDULED');

-- Marco Rossi su AZ203
INSERT INTO ticket (ticket_no, flight_id, passenger_id, fare_class, cabin_class, seat_number, price_amount, price_currency, status)
VALUES (
 '055-000001', 
 (SELECT flight_id FROM flight WHERE flight_number='AZ203'),
 (SELECT passenger_id FROM passenger WHERE last_name='Rossi'),
 'Y','ECONOMY','12A',350.00,'EUR','ISSUED');

-- Anna Bianchi su AZ203
INSERT INTO ticket (ticket_no, flight_id, passenger_id, fare_class, cabin_class, seat_number, price_amount, price_currency, status)
VALUES (
 '055-000002', 
 (SELECT flight_id FROM flight WHERE flight_number='AZ203'),
 (SELECT passenger_id FROM passenger WHERE last_name='Bianchi'),
 'Y','ECONOMY','12B',350.00,'EUR','ISSUED');

-- John Smith su DL101
INSERT INTO ticket (ticket_no, flight_id, passenger_id, fare_class, cabin_class, seat_number, price_amount, price_currency, status)
VALUES (
 '006-000003', 
 (SELECT flight_id FROM flight WHERE flight_number='DL101'),
 (SELECT passenger_id FROM passenger WHERE last_name='Smith'),
 'J','BUSINESS','4C',1800.00,'USD','ISSUED');

-- Emily Johnson su DL101
INSERT INTO ticket (ticket_no, flight_id, passenger_id, fare_class, cabin_class, seat_number, price_amount, price_currency, status)
VALUES (
 '006-000004', 
 (SELECT flight_id FROM flight WHERE flight_number='DL101'),
 (SELECT passenger_id FROM passenger WHERE last_name='Johnson'),
 'Y','ECONOMY','22F',650.00,'USD','ISSUED');

-- Hans Müller su LH400
INSERT INTO ticket (ticket_no, flight_id, passenger_id, fare_class, cabin_class, seat_number, price_amount, price_currency, status)
VALUES (
 '220-000005', 
 (SELECT flight_id FROM flight WHERE flight_number='LH400'),
 (SELECT passenger_id FROM passenger WHERE last_name='Müller'),
 'F','FIRST','1A',4500.00,'EUR','ISSUED');

-- Marco Rossi: 2 bagagli
INSERT INTO baggage (ticket_id, tag_code, weight_kg, is_oversize)
VALUES 
((SELECT ticket_id FROM ticket WHERE ticket_no='055-000001'),'AZ123456',23.5,0),
((SELECT ticket_id FROM ticket WHERE ticket_no='055-000001'),'AZ123457',10.0,0);

-- Anna Bianchi: 1 bagaglio oversize
INSERT INTO baggage (ticket_id, tag_code, weight_kg, is_oversize)
VALUES ((SELECT ticket_id FROM ticket WHERE ticket_no='055-000002'),'AZ223344',30.0,1);

-- John Smith: 1 bagaglio
INSERT INTO baggage (ticket_id, tag_code, weight_kg, is_oversize)
VALUES ((SELECT ticket_id FROM ticket WHERE ticket_no='006-000003'),'DL998877',25.0,0);

-- Emily Johnson: nessun bagaglio (caso utile per LEFT JOIN)

-- Hans Müller: 3 bagagli
INSERT INTO baggage (ticket_id, tag_code, weight_kg, is_oversize)
VALUES
((SELECT ticket_id FROM ticket WHERE ticket_no='220-000005'),'LH445566',18.0,0),
((SELECT ticket_id FROM ticket WHERE ticket_no='220-000005'),'LH445567',20.0,0),
((SELECT ticket_id FROM ticket WHERE ticket_no='220-000005'),'LH445568',35.0,1);






