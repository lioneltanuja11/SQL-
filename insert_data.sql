-- INSERT AIRPORTS
INSERT INTO Airport (name, city, country)
VALUES ('Kempegowda International', 'Bangalore', 'India'),
    ('Chhatrapati Shivaji Airport', 'Mumbai', 'India'),
    ('Indira Gandhi Airport', 'Delhi', 'India');
-- INSERT AIRCRAFTS
INSERT INTO Aircraft (model, total_seats)
VALUES ('Airbus A320', 180),
    ('Boeing 737', 160);
-- INSERT FLIGHTS
INSERT INTO Flight (
        aircraft_id,
        from_airport,
        to_airport,
        departure_time,
        arrival_time,
        price
    )
VALUES (
        1,
        1,
        2,
        '2025-01-01 06:00',
        '2025-01-01 08:00',
        5500
    ),
    (
        2,
        2,
        3,
        '2025-01-02 14:00',
        '2025-01-02 16:30',
        6000
    ),
    (
        1,
        3,
        1,
        '2025-01-03 09:00',
        '2025-01-03 11:30',
        6500
    );
-- INSERT PASSENGERS
INSERT INTO Passenger (name, email)
VALUES ('Lionel Tanuja', 'lionel@gmail.com'),
    ('Ananya Rao', 'ananya@gmail.com'),
    ('Rahul Kumar', 'rahul@gmail.com');
-- INSERT BOOKINGS
INSERT INTO Booking (passenger_id, flight_id, seat_no)
VALUES (1, 1, '12A'),
    (2, 2, '15C'),
    (3, 3, '18B');