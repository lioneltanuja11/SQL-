import sqlite3

# Connect to DB
conn = sqlite3.connect("airline.db")
cur = conn.cursor()

print("\n=== Airline Reservation System ===\n")

# Show all flights
def show_flights():
    print("\nAvailable Flights:")
    cur.execute("SELECT * FROM Flight_Details;")
    flights = cur.fetchall()
    for f in flights:
        print(f)

# Show all bookings
def show_bookings():
    print("\nYour Bookings:")
    cur.execute("SELECT * FROM Booking;")
    for b in cur.fetchall():
        print(b)

# Book a seat
def book_seat():
    passenger_id = int(input("Enter Passenger ID: "))
    flight_id = int(input("Enter Flight ID: "))
    seat = input("Enter Seat No (e.g., 12A): ")

    try:
        cur.execute("""
            INSERT INTO Booking (passenger_id, flight_id, seat_no)
            VALUES (?, ?, ?)
        """, (passenger_id, flight_id, seat))
        conn.commit()
        print("Seat booked successfully!")
    except Exception as e:
        print("Booking failed:", e)

# Main menu
while True:
    print("\n1. Show Flights")
    print("2. Show Bookings")
    print("3. Book a Seat")
    print("4. Exit")

    choice = input("Choose an option: ")

    if choice == "1":
        show_flights()
    elif choice == "2":
        show_bookings()
    elif choice == "3":
        book_seat()
    elif choice == "4":
        break
    else:
        print("Invalid option")

conn.close()
