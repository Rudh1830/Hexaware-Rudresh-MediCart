-- Day 8 - Set 2: Airline Seat Booking — Schema & Seed Data (SQL Server / T-SQL)

DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS seats;

CREATE TABLE seats (
    flight_id  INT NOT NULL,
    seat_no    VARCHAR(5) NOT NULL,
    status     VARCHAR(20) NOT NULL CHECK (status IN ('AVAILABLE', 'BOOKED')),
    PRIMARY KEY (flight_id, seat_no)
);

CREATE TABLE bookings (
    booking_id   INT IDENTITY(1,1) PRIMARY KEY,
    flight_id    INT NOT NULL,
    seat_no      VARCHAR(5) NOT NULL,
    passenger_id INT NOT NULL,
    fare         DECIMAL(10,2) NOT NULL CHECK (fare >= 0),
    booked_at    DATETIME NOT NULL DEFAULT GETDATE(),
    FOREIGN KEY (flight_id, seat_no) REFERENCES seats(flight_id, seat_no)
);

INSERT INTO seats (flight_id, seat_no, status) VALUES
    (101, '12A', 'AVAILABLE'),
    (101, '12B', 'BOOKED'),
    (101, '12C', 'BOOKED'),
    (101, '14A', 'BOOKED'),
    (102, '01A', 'BOOKED'),
    (102, '01B', 'BOOKED');

INSERT INTO bookings (flight_id, seat_no, passenger_id, fare, booked_at) VALUES
    (101, '12B', 5002, 7200.00, DATEADD(DAY, -3, GETDATE())),
    (101, '12C', 5003, 6500.00, DATEADD(DAY, -2, GETDATE())),
    (101, '14A', 5004, 6500.00, DATEADD(DAY, -1, GETDATE())),
    (102, '01A', 5005, 9800.00, DATEADD(DAY, -4, GETDATE())),
    (102, '01B', 5006, 8900.00, DATEADD(DAY, -2, GETDATE()));
