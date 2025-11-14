-- AIRLINE RESERVATION SYSTEM DATABASE
PRAGMA foreign_keys = ON;
-- AIRPORT TABLE
CREATE TABLE IF NOT EXISTS Airport (
    airport_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    city TEXT NOT NULL,
    country TEXT NOT NULL
);
-- AIRCRAFT TABLE
CREATE TABLE IF NOT EXISTS Aircraft (
    aircraft_id INTEGER PRIMARY KEY AUTOINCREMENT,
    model TEXT NOT NULL,
    total_seats INTEGER NOT NULL
);
-- FLIGHT TABLE
CREATE TABLE IF NOT EXISTS Flight (
    flight_id INTEGER PRIMARY KEY AUTOINCREMENT,
    aircraft_id INTEGER NOT NULL,
    from_airport INTEGER NOT NULL,
    to_airport INTEGER NOT NULL,
    departure_time TEXT NOT NULL,
    arrival_time TEXT NOT NULL,
    price REAL NOT NULL,
    FOREIGN KEY (aircraft_id) REFERENCES Aircraft(aircraft_id),
    FOREIGN KEY (from_airport) REFERENCES Airport(airport_id),
    FOREIGN KEY (to_airport) REFERENCES Airport(airport_id)
);
-- PASSENGER TABLE
CREATE TABLE IF NOT EXISTS Passenger (
    passenger_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL
);
-- BOOKING TABLE
CREATE TABLE IF NOT EXISTS Booking (
    booking_id INTEGER PRIMARY KEY AUTOINCREMENT,
    passenger_id INTEGER NOT NULL,
    flight_id INTEGER NOT NULL,
    seat_no TEXT NOT NULL,
    booking_time TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (passenger_id) REFERENCES Passenger(passenger_id),
    FOREIGN KEY (flight_id) REFERENCES Flight(flight_id)
);