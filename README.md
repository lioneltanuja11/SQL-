# Airline Reservation System (SQLite + VS Code)

Mini-industry simulation of an airline reservation system built with SQLite.
Features:
- Flight, aircraft, airport, booking, payments schema
- Seat-level bookings and instance-based seat map
- Triggers to prevent double-booking and audit operations
- Transactional booking flow via Python (`book_flight.py`)
- Useful analytic views and queries for dashboards

## Run locally
1. Open in VS Code.
2. Create DB:
   `sqlite3 airline.db < schema.sql`
   `sqlite3 airline.db < triggers.sql`
   `sqlite3 airline.db < seed.sql`  -- (if separated)
3. Run demo Python booking:
   `python book_flight.py`

## Highlighted skills
- Complex schema design, normalization
- Transactions, triggers (stored-proc alternatives)
- Views & indexes
- Python + SQLite integration
