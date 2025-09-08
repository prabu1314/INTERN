SQL> ed
Wrote file afiedt.buf

  1  CREATE TABLE Flights (
  2      flight_id NUMBER PRIMARY KEY,
  3      flight_number VARCHAR2(10) UNIQUE,
  4      departure_city VARCHAR2(50),
  5      arrival_city VARCHAR2(50),
  6      departure_time DATE,
  7      arrival_time DATE,
  8      total_seats NUMBER,
  9*     available_seats NUMBER )
SQL> /

Table created.

SQL> ED
Wrote file afiedt.buf

  1  CREATE TABLE Customers (
  2      customer_id NUMBER PRIMARY KEY,
  3      first_name VARCHAR2(50),
  4      last_name VARCHAR2(50),
  5      email VARCHAR2(100) UNIQUE,
  6*     phone VARCHAR2(15))
SQL> /

Table created.

SQL> ED
Wrote file afiedt.buf

  1  CREATE TABLE Seats (
  2      seat_id NUMBER PRIMARY KEY,
  3      flight_id NUMBER,
  4      seat_number VARCHAR2(5),
  5      class VARCHAR2(20),
  6      is_available CHAR(1) DEFAULT 'Y',
  7*     CONSTRAINT fk_seat_flight FOREIGN KEY (flight_id) REFERENCES Flights(flight_id))
SQL> /

Table created.

SQL> ED
Wrote file afiedt.buf

  1  CREATE TABLE Bookings (
  2      booking_id NUMBER PRIMARY KEY,
  3      customer_id NUMBER,
  4      flight_id NUMBER,
  5      seat_id NUMBER,
  6      booking_date DATE,
  7      status VARCHAR2(20) DEFAULT 'Confirmed',
  8      CONSTRAINT fk_booking_customer FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
  9      CONSTRAINT fk_booking_flight FOREIGN KEY (flight_id) REFERENCES Flights(flight_id),
 10*     CONSTRAINT fk_booking_seat FOREIGN KEY (seat_id) REFERENCES Seats(seat_id))
SQL> /

Table created.

SQL> INSERT INTO Flights (flight_id, flight_number, departure_city, arrival_city, departure_time, ar
rival_time, total_seats, available_seats)VALUES (1, 'AI101', 'New York', 'London', TO_DATE('2025-09-
01 08:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2025-09-01 20:00', 'YYYY-MM-DD HH24:MI'), 100, 100);

1 row created.

SQL> INSERT INTO Flights (flight_id, flight_number, departure_city, arrival_city, departure_time, ar
rival_time, total_seats, available_seats)VALUES (2, 'AI102', 'London', 'New York', TO_DATE('2025-09-
02 09:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2025-09-02 21:00', 'YYYY-MM-DD HH24:MI'), 120, 120);

1 row created.

SQL> INSERT INTO Customers (customer_id, first_name, last_name, email, phone)VALUES (1, 'John', 'Doe
', 'john.doe@email.com', '1234567890');

1 row created.

SQL> INSERT INTO Customers (customer_id, first_name, last_name, email, phone)VALUES (2, 'Jane', 'Smi
th', 'jane.smith@email.com', '0987654321');

1 row created.

SQL> INSERT INTO Seats (seat_id, flight_id, seat_number, class, is_available)VALUES (1, 1, '1A', 'Bu
siness', 'Y');

1 row created.

SQL> INSERT INTO Seats (seat_id, flight_id, seat_number, class, is_available)VALUES (2, 1, '1B', 'Bu
siness', 'Y');

1 row created.

SQL> INSERT INTO Seats (seat_id, flight_id, seat_number, class, is_available)VALUES (3, 2, '10A', 'E
conomy', 'Y');

1 row created.

SQL> INSERT INTO Bookings (booking_id, customer_id, flight_id, seat_id, booking_date, status)VALUES 
(1, 1, 1, 1, SYSDATE, 'Confirmed');

1 row created.

SQL> COMMIT;

Commit complete.

SQL> SELECT flight_number, departure_city, arrival_city, departure_time, available_seats
  2  FROM Flights
  3  WHERE available_seats > 0;

FLIGHT_NUM DEPARTURE_CITY                                     ARRIVAL_CITY                                       DEPARTURE AVAILABLE_SEATS
---------- -------------------------------------------------- --------------------------------------
AI101      New York                                           London                                             01-SEP-25             100
AI102      London                                             New York                                           02-SEP-25             120

SQL> SELECT seat_number, class
  2  FROM Seats
  3  WHERE flight_id = 1 AND is_available = 'Y';

SEAT_ CLASS
----- --------------------
1A    Business
1B    Business

SQL> SELECT b.booking_id, c.first_name, c.last_name, f.flight_number, s.seat_number
  2  FROM Bookings b, Customers c, Flights f, Seats s
  3  WHERE b.customer_id = c.customer_id
  4  AND b.flight_id = f.flight_id
  5  AND b.seat_id = s.seat_id;

BOOKING_ID FIRST_NAME                                         LAST_NAME                                          FLIGHT_NUM SEAT_
---------- -------------------------------------------------- --------------------------------------
         1 John                                               Doe                                                AI101      1A

SQL> CREATE OR REPLACE TRIGGER update_seat_on_booking
  2  AFTER INSERT ON Bookings
  3  FOR EACH ROW
  4  BEGIN
  5      UPDATE Seats
  6      SET is_available = 'N'
  7      WHERE seat_id = :NEW.seat_id;
  8      
  9      UPDATE Flights
 10      SET available_seats = available_seats - 1
 11      WHERE flight_id = :NEW.flight_id;
 12  END;
 13  /

Trigger created.

SQL> CREATE OR REPLACE TRIGGER update_seat_on_cancellation
  2  AFTER UPDATE OF status ON Bookings
  3  FOR EACH ROW
  4  WHEN (NEW.status = 'Cancelled')
  5  BEGIN
  6      UPDATE Seats
  7      SET is_available = 'Y'
  8      WHERE seat_id = :OLD.seat_id;
  9      
 10      UPDATE Flights
 11      SET available_seats = available_seats + 1
 12      WHERE flight_id = :OLD.flight_id;
 13  END;
 14  /

Trigger created.

SQL> CREATE OR REPLACE VIEW Flight_Availability ASSELECT flight_number, departure_city, arrival_city
, departure_time, available_seatsFROM FlightsWHERE available_seats > 0;
CREATE OR REPLACE VIEW Flight_Availability ASSELECT flight_number, departure_city, arrival_city, dep
                                           *
ERROR at line 1:
ORA-00905: missing keyword


SQL> CREATE OR REPLACE VIEW Flight_Availability AS
  2  SELECT flight_number, departure_city, arrival_city, departure_time, available_seats
  3  FROM Flights
  4  WHERE available_seats > 0;
CREATE OR REPLACE VIEW Flight_Availability AS
                       *
ERROR at line 1:
ORA-01031: insufficient privileges


SQL> GRANT CREATE VIEW TO SCOTT;
GRANT CREATE VIEW TO SCOTT
*
ERROR at line 1:
ORA-01031: insufficient privileges


SQL> @view.sql
SP2-0310: unable to open file "view.sql"
SQL> CONNECT SYSTEM/password;
ERROR:
ORA-01017: invalid username/password; logon denied


Warning: You are no longer connected to ORACLE.
SQL> CONNECT SYS/your_sys_password AS SYSDBA;
Connected.
SQL> GRANT CREATE TABLE, CREATE VIEW TO SCOTT;

Grant succeeded.

SQL> CONNECT SCOTT/TIGER;
Connected.
SQL> CREATE TABLE Flights (
  2      flight_id NUMBER PRIMARY KEY,
  3      flight_number VARCHAR2(10) UNIQUE,
  4      departure_city VARCHAR2(50),
  5      arrival_city VARCHAR2(50),
  6      departure_time DATE,
  7      arrival_time DATE,
  8      total_seats NUMBER,
  9      available_seats NUMBER
 10  );
CREATE TABLE Flights (
             *
ERROR at line 1:
ORA-00955: name is already used by an existing object


SQL> SELECT object_name, object_type 
  2  FROM user_objects 
  3  WHERE object_name = 'FLIGHTS';

OBJECT_NAME                                                                                                                      OBJECT_TYPE
----------------------------------------------------------------------------------------------------
FLIGHTS                                                                                                                          TABLE

SQL> DESCRIBE Flights;
 Name                                                                                                                                                                   
 ---------------------------------------------------------------------------------------------------
 FLIGHT_ID                                                                                                                                                              
 FLIGHT_NUMBER                                                                                                                                                          
 DEPARTURE_CITY                                                                                                                                                         
 ARRIVAL_CITY                                                                                                                                                           
 DEPARTURE_TIME                                                                                                                                                         
 ARRIVAL_TIME                                                                                                                                                           
 TOTAL_SEATS                                                                                                                                                            
 AVAILABLE_SEATS                                                                                                                                                        

SQL> DROP TABLE Flights;
DROP TABLE Flights
           *
ERROR at line 1:
ORA-02449: unique/primary keys in table referenced by foreign keys


SQL> SELECT * FROM Flights;

 FLIGHT_ID FLIGHT_NUM DEPARTURE_CITY                                     ARRIVAL_CITY                                       DEPARTURE ARRIVAL_T TOTAL_SEATS AVAIL
---------- ---------- -------------------------------------------------- ---------------------------
         1 AI101      New York                                           London                                             01-SEP-25 01-SEP-25         100             
         2 AI102      London                                             New York                                           02-SEP-25 02-SEP-25         120             

SQL> 

SQL> DESCRIBE Flights;
 Name                                                                                                                                                                   
 ---------------------------------------------------------------------------------------------------
 FLIGHT_ID                                                                                                                                                              
 FLIGHT_NUMBER                                                                                                                                                          
 DEPARTURE_CITY                                                                                                                                                         
 ARRIVAL_CITY                                                                                                                                                           
 DEPARTURE_TIME                                                                                                                                                         
 ARRIVAL_TIME                                                                                                                                                           
 TOTAL_SEATS                                                                                                                                                            
 AVAILABLE_SEATS                                                                                                                                                        

SQL> CREATE OR REPLACE VIEW Flight_Availability AS
  2  SELECT flight_number, departure_city, arrival_city, departure_time, available_seats
  3  FROM Flights
  4  WHERE available_seats > 0;

View created.

SQL> SELECT * FROM Flight_Availability;

FLIGHT_NUM DEPARTURE_CITY                                     ARRIVAL_CITY                                       DEPARTURE AVAILABLE_SEATS
---------- -------------------------------------------------- --------------------------------------
AI101      New York                                           London                                             01-SEP-25             100
AI102      London                                             New York                                           02-SEP-25             120

SQL> SELECT object_name, object_type 
  2  FROM user_objects 
  3  WHERE object_type = 'TABLE';

OBJECT_NAME                                                                                                                      OBJECT_TYPE
----------------------------------------------------------------------------------------------------
DEPT                                                                                                                             TABLE
EMP                                                                                                                              TABLE
BONUS                                                                                                                            TABLE
SALGRADE                                                                                                                         TABLE
FLIGHTS                                                                                                                          TABLE
CUSTOMERS                                                                                                                        TABLE
SEATS                                                                                                                            TABLE
BOOKINGS                                                                                                                         TABLE
TEAM                                                                                                                             TABLE
PLAYER                                                                                                                           TABLE
MATCHES                                                                                                                          TABLE
SCORE                                                                                                                            TABLE
PRODUCT                                                                                                                          TABLE
CUSTOMER                                                                                                                         TABLE
SAL                                                                                                                              TABLE
SALESMAN                                                                                                                         TABLE

16 rows selected.

SQL> SELECT * FROM Customers;

CUSTOMER_ID FIRST_NAME                                         LAST_NAME                                          EMAIL                                                 
----------- -------------------------------------------------- -------------------------------------
          1 John                                               Doe                                                john.doe@email.com                                    
          2 Jane                                               Smith                                              jane.smith@email.com                                  

SQL> SELECT * FROM Seats;

   SEAT_ID  FLIGHT_ID SEAT_ CLASS                I
---------- ---------- ----- -------------------- -
         1          1 1A    Business             Y
         2          1 1B    Business             Y
         3          2 10A   Economy              Y

SQL> SELECT * FROM Bookings;

BOOKING_ID CUSTOMER_ID  FLIGHT_ID    SEAT_ID BOOKING_D STATUS
---------- ----------- ---------- ---------- --------- --------------------
         1           1          1          1 19-AUG-25 Confirmed

SQL> SELECT flight_number, departure_city, arrival_city, departure_time, available_seatsFROM Flights
WHERE available_seats > 0;
SELECT flight_number, departure_city, arrival_city, departure_time, available_seatsFROM FlightsWHERE
                                                                                                    
ERROR at line 1:
ORA-00923: FROM keyword not found where expected


SQL> ED
Wrote file afiedt.buf

  1  SELECT flight_number, departure_city, arrival_city, departure_time, available_seats
  2  FROM Flights
  3* WHERE available_seats > 0
SQL> /

FLIGHT_NUM DEPARTURE_CITY                                     ARRIVAL_CITY                                       DEPARTURE AVAILABLE_SEATS
---------- -------------------------------------------------- --------------------------------------
AI101      New York                                           London                                             01-SEP-25             100
AI102      London                                             New York                                           02-SEP-25             120

SQL> ED
Wrote file afiedt.buf

  1  SELECT seat_number, class
  2  FROM Seats
  3* WHERE flight_id = 1 AND is_available = 'Y'
SQL> /

SEAT_ CLASS
----- --------------------
1A    Business
1B    Business

SQL> ED
Wrote file afiedt.buf

  1  SELECT b.booking_id, c.first_name, c.last_name, f.flight_number, s.seat_number
  2  FROM Bookings b, Customers c, Flights f, Seats s
  3  WHERE b.customer_id = c.customer_id
  4  AND b.flight_id = f.flight_id
  5* AND b.seat_id = s.seat_id
SQL> /

BOOKING_ID FIRST_NAME                                         LAST_NAME                                          FLIGHT_NUM SEAT_
---------- -------------------------------------------------- --------------------------------------
         1 John                                               Doe                                                AI101      1A

SQL> ED
Wrote file afiedt.buf

  1  SELECT f.flight_number, f.departure_city, f.arrival_city, COUNT(b.booking_id) AS total_bookings
  2  FROM Flights f
  3  LEFT JOIN Bookings b ON f.flight_id = b.flight_id
  4* GROUP BY f.flight_number, f.departure_city, f.arrival_city
SQL> /

FLIGHT_NUM DEPARTURE_CITY                                     ARRIVAL_CITY                                       TOTAL_BOOKINGS
---------- -------------------------------------------------- --------------------------------------
AI102      London                                             New York                                                        0
AI101      New York                                           London                                                          1

SQL> ED
Wrote file afiedt.buf

  1* ALTER TABLE Customers ADD points NUMBER DEFAULT 0
SQL> /

Table altered.

SQL> CREATE OR REPLACE TRIGGER award_pointsAFTER INSERT ON BookingsFOR EACH ROWBEGIN    UPDATE Custo
mers    SET points = points + 100    WHERE customer_id = :NEW.customer_id;END;/
  2  
  3  

SQL> ED
Wrote file afiedt.buf

  1  CREATE OR REPLACE TRIGGER award_points
  2  AFTER INSERT ON Bookings
  3  FOR EACH ROW
  4  BEGIN
  5      UPDATE Customers
  6      SET points = points + 100
  7      WHERE customer_id = :NEW.customer_id;
  8* END;
SQL> /

Trigger created.

SQL> @airline_reservation_system.sql
SP2-0310: unable to open file "airline_reservation_system.sql"
SQL> 


SQL> ED
Wrote file afiedt.buf

  1  CREATE OR REPLACE TRIGGER update_seat_on_booking
  2  AFTER INSERT ON Bookings
  3  FOR EACH ROW
  4  BEGIN
  5      UPDATE Seats
  6      SET is_available = 'N'
  7      WHERE seat_id = :NEW.seat_id;
  8      UPDATE Flights
  9      SET available_seats = available_seats - 1
 10      WHERE flight_id = :NEW.flight_id;
 11* END;
SQL> /

Trigger created.

SQL> CREATE OR REPLACE TRIGGER update_seat_on_cancellation
  2  AFTER UPDATE OF status ON Bookings
  3  FOR EACH ROW
  4  WHEN (NEW.status = 'Cancelled')
  5  BEGIN
  6      UPDATE Seats
  7      SET is_available = 'Y'
  8      WHERE seat_id = :OLD.seat_id;
  9      UPDATE Flights
 10      SET available_seats = available_seats + 1
 11      WHERE flight_id = :OLD.flight_id;
 12  END;
 13  /

Trigger created.

SQL> INSERT INTO Bookings (booking_id, customer_id, flight_id, seat_id, booking_date, status)
  2  VALUES (2, 2, 1, 2, SYSDATE, 'Confirmed');

1 row created.

SQL> COMMIT;

Commit complete.

SQL> SELECT * FROM Seats WHERE seat_id = 2;

   SEAT_ID  FLIGHT_ID SEAT_ CLASS                I
---------- ---------- ----- -------------------- -
         2          1 1B    Business             N

SQL> SELECT * FROM Flights WHERE flight_id = 1;

 FLIGHT_ID FLIGHT_NUM DEPARTURE_CITY                                     ARRIVAL_CITY                                       DEPARTURE ARRIVAL_T TOTAL_SEATS AVAIL
---------- ---------- -------------------------------------------------- ---------------------------
         1 AI101      New York                                           London                                             01-SEP-25 01-SEP-25         100             

SQL> SELECT points FROM Customers WHERE customer_id = 2;

    POINTS
----------
       100

SQL> ED
Wrote file afiedt.buf

  1  SELECT * FROM Seats WHERE seat_id = 2;
  2  //SELECT * FROM Flights WHERE flight_id = 1;
  3* //SELECT points FROM Customers WHERE customer_id = 2;
SQL> /
SELECT * FROM Seats WHERE seat_id = 2;
                                     *
ERROR at line 1:
ORA-00911: invalid character


SQL> ED
Wrote file afiedt.buf

  1  SELECT * FROM Seats WHERE seat_id = 2
  2  //SELECT * FROM Flights WHERE flight_id = 1;
  3* //SELECT points FROM Customers WHERE customer_id = 2;
SQL> /
//SELECT * FROM Flights WHERE flight_id = 1;
 *
ERROR at line 2:
ORA-00936: missing expression


SQL> SELECT * FROM Seats WHERE seat_id = 2;

   SEAT_ID  FLIGHT_ID SEAT_ CLASS                I
---------- ---------- ----- -------------------- -
         2          1 1B    Business             N

SQL> SELECT * FROM Flights WHERE flight_id = 1;

 FLIGHT_ID FLIGHT_NUM DEPARTURE_CITY                                     ARRIVAL_CITY                                       DEPARTURE ARRIVAL_T TOTAL_SEATS AVAIL
---------- ---------- -------------------------------------------------- ---------------------------
         1 AI101      New York                                           London                                             01-SEP-25 01-SEP-25         100             

SQL> SELECT points FROM Customers WHERE customer_id = 2;

    POINTS
----------
       100

SQL> UPDATE Bookings
  2  SET status = 'Cancelled'
  3  WHERE booking_id = 2;

1 row updated.

SQL> COMMIT;

Commit complete.

SQL> SELECT * FROM Seats WHERE seat_id = 2;

   SEAT_ID  FLIGHT_ID SEAT_ CLASS                I
---------- ---------- ----- -------------------- -
         2          1 1B    Business             Y

SQL> SELECT * FROM Flights WHERE flight_id = 1;

 FLIGHT_ID FLIGHT_NUM DEPARTURE_CITY                                     ARRIVAL_CITY                                       DEPARTURE ARRIVAL_T TOTAL_SEATS AVAIL
---------- ---------- -------------------------------------------------- ---------------------------
         1 AI101      New York                                           London                                             01-SEP-25 01-SEP-25         100             


SQL> ALTER TABLE Flights MODIFY available_seats NUMBER NOT NULL;

Table altered.

SQL> CREATE OR REPLACE TRIGGER update_seat_on_bookingAFTER INSERT ON BookingsFOR EACH ROWBEGIN    UP
DATE Seats    SET is_available = 'N'    WHERE seat_id = :NEW.seat_id;    UPDATE Flights    SET avail
able_seats = available_seats - 1    WHERE flight_id = :NEW.flight_id    AND available_seats > 0; -- 
Prevent negative valuesEND;/
  2  
  3  
  4  
  5  
  6  
  7  

SQL> CREATE OR REPLACE TRIGGER update_seat_on_bookingAFTER INSERT ON BookingsFOR EACH ROWBEGIN    UP
DATE Seats    SET is_available = 'N'    WHERE seat_id = :NEW.seat_id;    UPDATE Flights    SET avail
able_seats = available_seats - 1    WHERE flight_id = :NEW.flight_id    AND available_seats > 0; -- 
Prevent negative valuesEND;/
  2  

SQL> ed
Wrote file afiedt.buf

  1  CREATE OR REPLACE TRIGGER update_seat_on_booking
  2  AFTER INSERT ON Bookings
  3  FOR EACH ROW
  4  BEGIN
  5      UPDATE Seats
  6      SET is_available = 'N'
  7      WHERE seat_id = :NEW.seat_id;
  8      UPDATE Flights
  9      SET available_seats = available_seats - 1
 10      WHERE flight_id = :NEW.flight_id
 11      AND available_seats > 0; -- Prevent negative values
 12* END;
SQL> /

Trigger created.

SQL> ed
Wrote file afiedt.buf

  1  CREATE OR REPLACE TRIGGER update_seat_on_cancellation
  2  AFTER UPDATE OF status ON Bookings
  3  FOR EACH ROW
  4  WHEN (NEW.status = 'Cancelled')
  5  BEGIN
  6      UPDATE Seats
  7      SET is_available = 'Y'
  8      WHERE seat_id = :OLD.seat_id;
  9      UPDATE Flights
 10      SET available_seats = available_seats + 1
 11      WHERE flight_id = :OLD.flight_id;
 12* END;
SQL> /

Trigger created.

SQL> INSERT INTO Bookings (booking_id, customer_id, flight_id, seat_id, booking_date, status)VALUES 
(3, 2, 1, 2, SYSDATE, 'Confirmed');

1 row created.

SQL> 
SQL> commit;

Commit complete.

SQL> SELECT * FROM Seats WHERE seat_id = 2;

   SEAT_ID  FLIGHT_ID SEAT_ CLASS                I
---------- ---------- ----- -------------------- -
         2          1 1B    Business             N

SQL> SELECT * FROM Flights WHERE flight_id = 1;

 FLIGHT_ID FLIGHT_NUM DEPARTURE_CITY                                     ARRIVAL_CITY                                       DEPARTURE ARRIVAL_T TOTAL_SEATS AVAIL
---------- ---------- -------------------------------------------------- ---------------------------
         1 AI101      New York                                           London                                             01-SEP-25 01-SEP-25         100             

SQL> SELECT points FROM Customers WHERE customer_id = 2;

    POINTS
----------
       200

SQL> UPDATE Bookings
  2  SET status = 'Cancelled'
  3  WHERE booking_id = 3;

1 row updated.

SQL> COMMIT;

Commit complete.

SQL> SELECT * FROM Seats WHERE seat_id = 2;

   SEAT_ID  FLIGHT_ID SEAT_ CLASS                I
---------- ---------- ----- -------------------- -
         2          1 1B    Business             Y

SQL> SELECT * FROM Flights WHERE flight_id = 1;

 FLIGHT_ID FLIGHT_NUM DEPARTURE_CITY                                     ARRIVAL_CITY                                       DEPARTURE ARRIVAL_T TOTAL_SEATS AVAIL
---------- ---------- -------------------------------------------------- ---------------------------
         1 AI101      New York                                           London                                             01-SEP-25 01-SEP-25         100             

SQL> SELECT trigger_name, status FROM user_triggers WHERE trigger_name IN ('UPDATE_SEAT_ON_BOOKING',
 'UPDATE_SEAT_ON_CANCELLATION');

TRIGGER_NAME                   STATUS
------------------------------ --------
UPDATE_SEAT_ON_BOOKING         ENABLED
UPDATE_SEAT_ON_CANCELLATION    ENABLED

SQL> SELECT * FROM Flight_Availability;

FLIGHT_NUM DEPARTURE_CITY                                     ARRIVAL_CITY                                       DEPARTURE AVAILABLE_SEATS
---------- -------------------------------------------------- --------------------------------------
AI101      New York                                           London                                             01-SEP-25             100
AI102      London                                             New York                                           02-SEP-25             120

SQL> SELECT seat_number, class FROM Seats WHERE flight_id = 1 AND is_available = 'Y';

SEAT_ CLASS
----- --------------------
1A    Business
1B    Business

SQL> SELECT b.booking_id, c.first_name, c.last_name, f.flight_number, s.seat_numberFROM Bookings b, 
Customers c, Flights f, Seats sWHERE b.customer_id = c.customer_id AND b.flight_id = f.flight_id AND
 b.seat_id = s.seat_id;
SELECT b.booking_id, c.first_name, c.last_name, f.flight_number, s.seat_numberFROM Bookings b, Custo
                                                                                            *
ERROR at line 1:
ORA-00923: FROM keyword not found where expected


SQL> d
SP2-0042: unknown command "d" - rest of line ignored.
SQL> ed
Wrote file afiedt.buf

  1  SELECT b.booking_id, c.first_name, c.last_name, f.flight_number, s.seat_number
  2  FROM Bookings b, Customers c, Flights f, Seats s
  3* WHERE b.customer_id = c.customer_id AND b.flight_id = f.flight_id AND b.seat_id = s.seat_id
SQL> /

BOOKING_ID FIRST_NAME                                         LAST_NAME                                          FLIGHT_NUM SEAT_
---------- -------------------------------------------------- --------------------------------------
         2 Jane                                               Smith                                              AI101      1B
         3 Jane                                               Smith                                              AI101      1B
         1 John                                               Doe                                                AI101      1A

SQL> SELECT f.flight_number, f.departure_city, f.arrival_city, COUNT(b.booking_id) AS total_bookings
FROM Flights f LEFT JOIN Bookings b ON f.flight_id = b.flight_idGROUP BY f.flight_number, f.departur
e_city, f.arrival_city;
SELECT f.flight_number, f.departure_city, f.arrival_city, COUNT(b.booking_id) AS total_bookingsFROM 
                                                                                                    
ERROR at line 1:
ORA-00923: FROM keyword not found where expected


SQL> fed
SP2-0042: unknown command "fed" - rest of line ignored.
SQL> ed
Wrote file afiedt.buf

  1  SELECT f.flight_number, f.departure_city, f.arrival_city, COUNT(b.booking_id) AS total_bookings
  2  FROM Flights f LEFT JOIN Bookings b ON f.flight_id = b.flight_id
  3* GROUP BY f.flight_number, f.departure_city, f.arrival_city
SQL> /

FLIGHT_NUM DEPARTURE_CITY                                     ARRIVAL_CITY                                       TOTAL_BOOKINGS
---------- -------------------------------------------------- --------------------------------------
AI102      London                                             New York                                                        0
AI101      New York                                           London                                                          3





############################################################

SQL> ALTER TABLE Flights MODIFY available_seats NUMBER NOT NULL;

Table altered.

SQL> CREATE OR REPLACE TRIGGER update_seat_on_bookingAFTER INSERT ON BookingsFOR EACH ROWBEGIN    UP
DATE Seats    SET is_available = 'N'    WHERE seat_id = :NEW.seat_id;    UPDATE Flights    SET avail
able_seats = available_seats - 1    WHERE flight_id = :NEW.flight_id    AND available_seats > 0; -- 
Prevent negative valuesEND;/
  2  
  3  
  4  
  5  
  6  
  7  

SQL> CREATE OR REPLACE TRIGGER update_seat_on_bookingAFTER INSERT ON BookingsFOR EACH ROWBEGIN    UP
DATE Seats    SET is_available = 'N'    WHERE seat_id = :NEW.seat_id;    UPDATE Flights    SET avail
able_seats = available_seats - 1    WHERE flight_id = :NEW.flight_id    AND available_seats > 0; -- 
Prevent negative valuesEND;/
  2  

SQL> ed
Wrote file afiedt.buf

  1  CREATE OR REPLACE TRIGGER update_seat_on_booking
  2  AFTER INSERT ON Bookings
  3  FOR EACH ROW
  4  BEGIN
  5      UPDATE Seats
  6      SET is_available = 'N'
  7      WHERE seat_id = :NEW.seat_id;
  8      UPDATE Flights
  9      SET available_seats = available_seats - 1
 10      WHERE flight_id = :NEW.flight_id
 11      AND available_seats > 0; -- Prevent negative values
 12* END;
SQL> /

Trigger created.

SQL> ed
Wrote file afiedt.buf

  1  CREATE OR REPLACE TRIGGER update_seat_on_cancellation
  2  AFTER UPDATE OF status ON Bookings
  3  FOR EACH ROW
  4  WHEN (NEW.status = 'Cancelled')
  5  BEGIN
  6      UPDATE Seats
  7      SET is_available = 'Y'
  8      WHERE seat_id = :OLD.seat_id;
  9      UPDATE Flights
 10      SET available_seats = available_seats + 1
 11      WHERE flight_id = :OLD.flight_id;
 12* END;
SQL> /

Trigger created.

SQL> INSERT INTO Bookings (booking_id, customer_id, flight_id, seat_id, booking_date, status)VALUES 
(3, 2, 1, 2, SYSDATE, 'Confirmed');

1 row created.

SQL> 
SQL> commit;

Commit complete.

SQL> SELECT * FROM Seats WHERE seat_id = 2;

   SEAT_ID  FLIGHT_ID SEAT_ CLASS                I
---------- ---------- ----- -------------------- -
         2          1 1B    Business             N

SQL> SELECT * FROM Flights WHERE flight_id = 1;

 FLIGHT_ID FLIGHT_NUM DEPARTURE_CITY                                     ARRIVAL_CITY                                       DEPARTURE ARRIVAL_T TOTAL_SEATS AVAIL
---------- ---------- -------------------------------------------------- ---------------------------
         1 AI101      New York                                           London                                             01-SEP-25 01-SEP-25         100             

SQL> SELECT points FROM Customers WHERE customer_id = 2;

    POINTS
----------
       200

SQL> UPDATE Bookings
  2  SET status = 'Cancelled'
  3  WHERE booking_id = 3;

1 row updated.

SQL> COMMIT;

Commit complete.

SQL> SELECT * FROM Seats WHERE seat_id = 2;

   SEAT_ID  FLIGHT_ID SEAT_ CLASS                I
---------- ---------- ----- -------------------- -
         2          1 1B    Business             Y

SQL> SELECT * FROM Flights WHERE flight_id = 1;

 FLIGHT_ID FLIGHT_NUM DEPARTURE_CITY                                     ARRIVAL_CITY                                       DEPARTURE ARRIVAL_T TOTAL_SEATS AVAIL
---------- ---------- -------------------------------------------------- ---------------------------
         1 AI101      New York                                           London                                             01-SEP-25 01-SEP-25         100             

SQL> SELECT trigger_name, status FROM user_triggers WHERE trigger_name IN ('UPDATE_SEAT_ON_BOOKING',
 'UPDATE_SEAT_ON_CANCELLATION');

TRIGGER_NAME                   STATUS
------------------------------ --------
UPDATE_SEAT_ON_BOOKING         ENABLED
UPDATE_SEAT_ON_CANCELLATION    ENABLED

SQL> SELECT * FROM Flight_Availability;

FLIGHT_NUM DEPARTURE_CITY                                     ARRIVAL_CITY                                       DEPARTURE AVAILABLE_SEATS
---------- -------------------------------------------------- --------------------------------------
AI101      New York                                           London                                             01-SEP-25             100
AI102      London                                             New York                                           02-SEP-25             120

SQL> SELECT seat_number, class FROM Seats WHERE flight_id = 1 AND is_available = 'Y';

SEAT_ CLASS
----- --------------------
1A    Business
1B    Business

SQL> SELECT b.booking_id, c.first_name, c.last_name, f.flight_number, s.seat_numberFROM Bookings b, 
Customers c, Flights f, Seats sWHERE b.customer_id = c.customer_id AND b.flight_id = f.flight_id AND
 b.seat_id = s.seat_id;
SELECT b.booking_id, c.first_name, c.last_name, f.flight_number, s.seat_numberFROM Bookings b, Custo
                                                                                            *
ERROR at line 1:
ORA-00923: FROM keyword not found where expected


SQL> d
SP2-0042: unknown command "d" - rest of line ignored.
SQL> ed
Wrote file afiedt.buf

  1  SELECT b.booking_id, c.first_name, c.last_name, f.flight_number, s.seat_number
  2  FROM Bookings b, Customers c, Flights f, Seats s
  3* WHERE b.customer_id = c.customer_id AND b.flight_id = f.flight_id AND b.seat_id = s.seat_id
SQL> /

BOOKING_ID FIRST_NAME                                         LAST_NAME                                          FLIGHT_NUM SEAT_
---------- -------------------------------------------------- --------------------------------------
         2 Jane                                               Smith                                              AI101      1B
         3 Jane                                               Smith                                              AI101      1B
         1 John                                               Doe                                                AI101      1A

SQL> SELECT f.flight_number, f.departure_city, f.arrival_city, COUNT(b.booking_id) AS total_bookings
FROM Flights f LEFT JOIN Bookings b ON f.flight_id = b.flight_idGROUP BY f.flight_number, f.departur
e_city, f.arrival_city;
SELECT f.flight_number, f.departure_city, f.arrival_city, COUNT(b.booking_id) AS total_bookingsFROM 
                                                                                                    
ERROR at line 1:
ORA-00923: FROM keyword not found where expected


SQL> fed
SP2-0042: unknown command "fed" - rest of line ignored.
SQL> ed
Wrote file afiedt.buf

  1  SELECT f.flight_number, f.departure_city, f.arrival_city, COUNT(b.booking_id) AS total_bookings
  2  FROM Flights f LEFT JOIN Bookings b ON f.flight_id = b.flight_id
  3* GROUP BY f.flight_number, f.departure_city, f.arrival_city
SQL> /

FLIGHT_NUM DEPARTURE_CITY                                     ARRIVAL_CITY                                       TOTAL_BOOKINGS
---------- -------------------------------------------------- --------------------------------------
AI102      London                                             New York                                                        0
AI101      New York                                           London                                                          3

SQL> SELECT flight_id, flight_number, available_seats FROM Flights;

 FLIGHT_ID FLIGHT_NUM AVAILABLE_SEATS
---------- ---------- ---------------
         1 AI101                  100
         2 AI102                  120

SQL> ELECT * FROM Flights WHERE flight_id = 1;
SP2-0734: unknown command beginning "ELECT * FR..." - rest of line ignored.
SQL> SELECT * FROM Flights WHERE flight_id = 1;

 FLIGHT_ID FLIGHT_NUM DEPARTURE_CITY                                     ARRIVAL_CITY                                       DEPARTURE ARRIVAL_T TOTAL_SEATS AVAIL
---------- ---------- -------------------------------------------------- ---------------------------
         1 AI101      New York                                           London                                             01-SEP-25 01-SEP-25         100             

SQL> 