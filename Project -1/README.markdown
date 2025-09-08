# Airline Reservation System

## Overview
This project implements an **Airline Reservation System** using **Oracle SQL*Plus** to manage flights, customers, seats, and bookings. The system demonstrates relational database concepts, including normalized tables, constraints, triggers, views, and queries. It includes a unique feature to award customer points for bookings, enhancing user engagement. The project was developed as part of a DBMS course to showcase SQL skills for real-world applications.

## Features
- **Database Schema**: Four normalized tables (`Flights`, `Customers`, `Seats`, `Bookings`) with primary and foreign key constraints.
- **Flight Availability View**: Displays flights with available seats.
- **Triggers**: Automate seat availability updates and award customer points.
- **Queries**: Support flight search, seat availability, booking details, and a booking summary report.
- **Enhancement**: Customer points system to reward bookings.

## Database Schema
The system uses four tables with appropriate constraints to ensure data integrity.

### Tables
1. **Flights**
   - Columns:
     - `flight_id` (NUMBER, PRIMARY KEY)
     - `flight_number` (VARCHAR2(10), UNIQUE)
     - `departure_city` (VARCHAR2(50))
     - `arrival_city` (VARCHAR2(50))
     - `departure_time` (DATE)
     - `arrival_time` (DATE)
     - `total_seats` (NUMBER)
     - `available_seats` (NUMBER, NOT NULL)
   - Purpose: Stores flight details.

2. **Customers**
   - Columns:
     - `customer_id` (NUMBER, PRIMARY KEY)
     - `first_name` (VARCHAR2(50))
     - `last_name` (VARCHAR2(50))
     - `email` (VARCHAR2(100), UNIQUE)
     - `phone` (VARCHAR2(15))
     - `points` (NUMBER, DEFAULT 0)
   - Purpose: Stores customer information and loyalty points.

3. **Seats**
   - Columns:
     - `seat_id` (NUMBER, PRIMARY KEY)
     - `flight_id` (NUMBER, FOREIGN KEY referencing `Flights(flight_id)`)
     - `seat_number` (VARCHAR2(5))
     - `class` (VARCHAR2(20))
     - `is_available` (CHAR(1), DEFAULT 'Y')
   - Purpose: Tracks seats for each flight.

4. **Bookings**
   - Columns:
     - `booking_id` (NUMBER, PRIMARY KEY)
     - `customer_id` (NUMBER, FOREIGN KEY referencing `Customers(customer_id)`)
     - `flight_id` (NUMBER, FOREIGN KEY referencing `Flights(flight_id)`)
     - `seat_id` (NUMBER, FOREIGN KEY referencing `Seats(seat_id)`)
     - `booking_date` (DATE)
     - `status` (VARCHAR2(20), DEFAULT 'Confirmed')
   - Purpose: Records customer bookings.

### View
- **Flight_Availability**:
  - SQL:
    ```sql
    CREATE OR REPLACE VIEW Flight_Availability AS
    SELECT flight_number, departure_city, arrival_city, departure_time, available_seats
    FROM Flights
    WHERE available_seats > 0;
    ```
  - Purpose: Shows flights with available seats.

## Triggers
Three triggers automate key functionalities:
1. **update_seat_on_booking**:
   - Trigger: After inserting a booking.
   - Action: Sets `Seats.is_available` to `'N'` and decrements `Flights.available_seats` by 1.
   - SQL:
     ```sql
     CREATE OR REPLACE TRIGGER update_seat_on_booking
     AFTER INSERT ON Bookings
     FOR EACH ROW
     DECLARE
         v_available_seats NUMBER;
     BEGIN
         UPDATE Seats
         SET is_available = 'N'
         WHERE seat_id = :NEW.seat_id;
         SELECT available_seats INTO v_available_seats
         FROM Flights
         WHERE flight_id = :NEW.flight_id;
         IF v_available_seats > 0 THEN
             UPDATE Flights
             SET available_seats = available_seats - 1
             WHERE flight_id = :NEW.flight_id;
         END IF;
     END;
     /
     ```

2. **update_seat_on_cancellation**:
   - Trigger: After updating `Bookings.status` to `'Cancelled'`.
   - Action: Sets `Seats.is_available` to `'Y'` and increments `Flights.available_seats` by 1.
   - SQL:
     ```sql
     CREATE OR REPLACE TRIGGER update_seat_on_cancellation
     AFTER UPDATE OF status ON Bookings
     FOR EACH ROW
     WHEN (NEW.status = 'Cancelled')
     BEGIN
         UPDATE Seats
         SET is_available = 'Y'
         WHERE seat_id = :OLD.seat_id;
         UPDATE Flights
         SET available_seats = available_seats + 1
         WHERE flight_id = :OLD.flight_id;
     END;
     /
     ```

3. **award_points**:
   - Trigger: After inserting a booking.
   - Action: Adds 100 points to `Customers.points` for the booking customer.
   - SQL:
     ```sql
     CREATE OR REPLACE TRIGGER award_points
     AFTER INSERT ON Bookings
     FOR EACH ROW
     BEGIN
         UPDATE Customers
         SET points = points + 100
         WHERE customer_id = :NEW.customer_id;
     END;
     /
     ```

## Sample Data
Example data inserted to test the system:
```sql
-- Flights
INSERT INTO Flights (flight_id, flight_number, departure_city, arrival_city, departure_time, arrival_time, total_seats, available_seats)
VALUES (1, 'AI101', 'New York', 'London', TO_DATE('2025-09-01 08:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2025-09-01 20:00', 'YYYY-MM-DD HH24:MI'), 100, 100);
INSERT INTO Flights (flight_id, flight_number, departure_city, arrival_city, departure_time, arrival_time, total_seats, available_seats)
VALUES (2, 'AI102', 'London', 'New York', TO_DATE('2025-09-02 09:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2025-09-02 21:00', 'YYYY-MM-DD HH24:MI'), 120, 120);

-- Customers
INSERT INTO Customers (customer_id, first_name, last_name, email, phone)
VALUES (1, 'John', 'Doe', 'john.doe@email.com', '1234567890');
INSERT INTO Customers (customer_id, first_name, last_name, email, phone)
VALUES (2, 'Jane', 'Smith', 'jane.smith@email.com', '0987654321');

-- Seats
INSERT INTO Seats (seat_id, flight_id, seat_number, class, is_available)
VALUES (1, 1, '1A', 'Business', 'Y');
INSERT INTO Seats (seat_id, flight_id, seat_number, class, is_available)
VALUES (2, 1, '1B', 'Business', 'Y');
INSERT INTO Seats (seat_id, flight_id, seat_number, class, is_available)
VALUES (3, 2, '10A', 'Economy', 'Y');

-- Bookings
INSERT INTO Bookings (booking_id, customer_id, flight_id, seat_id, booking_date, status)
VALUES (1, 1, 1, 1, SYSDATE, 'Confirmed');
COMMIT;
```

## Queries
Key queries for system functionality:
1. **Flight Search**:
   ```sql
   SELECT flight_number, departure_city, arrival_city, departure_time, available_seats
   FROM Flights
   WHERE available_seats > 0;
   ```
   Output:
   ```
   FLIGHT_NUM DEPARTURE_CITY ARRIVAL_CITY DEPARTURE AVAILABLE_SEATS
   ---------- -------------- ------------ --------- --------------
   AI101      New York       London       01-SEP-25 100
   AI102      London         New York     02-SEP-25 120
   ```

2. **Available Seats**:
   ```sql
   SELECT seat_number, class
   FROM Seats
   WHERE flight_id = 1 AND is_available = 'Y';
   ```
   Output:
   ```
   SEAT_NUMBER CLASS
   ----------- --------
   1A          Business
   1B          Business
   ```

3. **Booking Details**:
   ```sql
   SELECT b.booking_id, c.first_name, c.last_name, f.flight_number, s.seat_number
   FROM Bookings b, Customers c, Flights f, Seats s
   WHERE b.customer_id = c.customer_id AND b.flight_id = f.flight_id AND b.seat_id = s.seat_id;
   ```
   Output:
   ```
   BOOKING_ID FIRST_NAME LAST_NAME FLIGHT_NUM SEAT_NUMBER
   ---------- ---------- --------- ---------- -----------
   1          John       Doe       AI101      1A
   ```

4. **Booking Summary Report**:
   ```sql
   SELECT f.flight_number, f.departure_city, f.arrival_city, COUNT(b.booking_id) AS total_bookings
   FROM Flights f LEFT JOIN Bookings b ON f.flight_id = b.flight_id
   GROUP BY f.flight_number, f.departure_city, f.arrival_city;
   ```
   Output:
   ```
   FLIGHT_NUM DEPARTURE_CITY ARRIVAL_CITY TOTAL_BOOKINGS
   ---------- -------------- ------------ --------------
   AI101      New York       London       1
   AI102      London         New York     0
   ```

## Enhancement
- **Customer Points System**:
  - Added a `points` column to `Customers` (default 0).
  - The `award_points` trigger adds 100 points per booking.
  - Example: After two bookings, Jane Smith has 200 points.

## Challenges Faced
- **ORA-01031: insufficient privileges**: Resolved by granting `CREATE TABLE` and `CREATE VIEW` to the `SCOTT` user using `SYS`.
- **ORA-02449: unique/primary keys in table referenced by foreign keys**: Confirmed `Flights` table existed and was referenced by `Seats` and `Bookings`.
- **SP2-0310: unable to open file**: Ensured SQL file was created in the correct SQL*Plus directory.
- **Trigger Issue**: Fixed `available_seats` not updating by adding `NOT NULL` constraint and debugging triggers.

## Setup and Running
1. **Prerequisites**:
   - Oracle Database with SQL*Plus.
   - User account (e.g., `SCOTT`) with `CREATE TABLE` and `CREATE VIEW` privileges.

2. **Steps**:
   - Clone this repository.
   - Open SQL*Plus and connect as `SCOTT` (e.g., `CONNECT SCOTT/TIGER`).
   - Run the SQL script:
     ```sql
     @airline_reservation_system.sql
     ```
   - Note: Skip `CREATE TABLE` and `INSERT` commands for existing objects to avoid `ORA-00955` errors.
   - Test queries and triggers as shown above.

3. **File**:
   - `airline_reservation_system.sql`: Contains all table creations, sample data, view, triggers, and queries.

## Future Improvements
- Add a stored procedure for fare calculation based on flight class.
- Implement a query to rank customers by points.
- Add a user interface (e.g., using Python or Java) to interact with the database.

## License
This project is for educational purposes and licensed under the MIT License.