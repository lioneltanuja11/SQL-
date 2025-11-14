-- VIEW: FLIGHT DETAILS WITH AIRPORT AND AIRCRAFT INFO
CREATE VIEW IF NOT EXISTS Flight_Details AS
SELECT Flight.flight_id,
    Aircraft.model AS aircraft,
    A1.city AS from_city,
    A2.city AS to_city,
    departure_time,
    arrival_time,
    price
FROM Flight
    JOIN Aircraft ON Flight.aircraft_id = Aircraft.aircraft_id
    JOIN Airport A1 ON Flight.from_airport = A1.airport_id
    JOIN Airport A2 ON Flight.to_airport = A2.airport_id;
-- TRIGGER: Prevent double booking of same seat
CREATE TRIGGER IF NOT EXISTS prevent_same_seat BEFORE
INSERT ON Booking BEGIN
SELECT CASE
        WHEN EXISTS (
            SELECT 1
            FROM Booking
            WHERE flight_id = NEW.flight_id
                AND seat_no = NEW.seat_no
        ) THEN RAISE(ABORT, 'Seat already booked!')
    END;
END;
-- TRANSACTION EXAMPLE
BEGIN TRANSACTION;
INSERT INTO Passenger (name, email)
VALUES ('New User', 'newuser@gmail.com');
INSERT INTO Booking (passenger_id, flight_id, seat_no)
VALUES (4, 1, '20A');
COMMIT;