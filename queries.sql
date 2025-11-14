-- Show all flights
SELECT *
FROM Flight_Details;
-- Show all bookings
SELECT *
FROM Booking;
-- Check available seats for a flight
SELECT seat_no
FROM Booking
WHERE flight_id = 1;
-- Try booking a duplicate seat (should fail)
INSERT INTO Booking (passenger_id, flight_id, seat_no)
VALUES (1, 1, '12A');