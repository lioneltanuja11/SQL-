INSERT INTO Airports (name, city, country, code)
VALUES (
        'Kempegowda International Airport',
        'Bangalore',
        'India',
        'BLR'
    ),
    (
        'Indira Gandhi International Airport',
        'Delhi',
        'India',
        'DEL'
    ),
    (
        'Chhatrapati Shivaji Maharaj Airport',
        'Mumbai',
        'India',
        'BOM'
    ),
    (
        'Dubai International Airport',
        'Dubai',
        'UAE',
        'DXB'
    );
INSERT INTO Airlines (airline_name, contact_number, headquarters)
VALUES ('Air India', '1800-180-1407', 'New Delhi'),
    ('IndiGo', '0124-4352500', 'Gurgaon'),
    ('Emirates', '04-214-4444', 'Dubai');
INSERT INTO Flights (
        airline_id,
        source_airport,
        destination_airport,
        departure_time,
        arrival_time,
        total_seats
    )
VALUES (
        1,
        1,
        3,
        '2025-12-01 08:00',
        '2025-12-01 09:45',
        180
    ),
    (
        2,
        3,
        2,
        '2025-12-02 14:30',
        '2025-12-02 16:00',
        200
    ),
    (
        3,
        2,
        4,
        '2025-12-03 09:00',
        '2025-12-03 13:00',
        220
    );
INSERT INTO Passengers (name, age, gender, email, phone)
VALUES (
        'Rahul Sharma',
        28,
        'Male',
        'rahul@example.com',
        '9999988888'
    ),
    (
        'Aditi Verma',
        22,
        'Female',
        'aditi@example.com',
        '8888877777'
    );
INSERT INTO Bookings (passenger_id, flight_id, seat_number)
VALUES (1, 1, 'A01'),
    (2, 2, 'B05');
INSERT INTO Payments (booking_id, amount, payment_method)
VALUES (1, 4500, 'UPI'),
    (2, 5200, 'Credit Card');
INSERT INTO Tickets (booking_id, ticket_number)
VALUES (1, 'TKT20250001'),
    (2, 'TKT20250002');