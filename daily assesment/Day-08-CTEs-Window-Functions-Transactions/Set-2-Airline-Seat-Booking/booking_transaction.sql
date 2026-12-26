-- Day 8 - Set 2: Airline Seat Booking Transaction
DECLARE @FlightId INT = 101,
        @SeatNo   VARCHAR(5) = '12A',
        @PassId   INT = 5001,
        @Fare     DECIMAL(10,2) = 6500.00;

BEGIN TRY
    SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
    BEGIN TRAN;

    IF NOT EXISTS (
        SELECT 1 FROM seats
        WHERE flight_id = @FlightId AND seat_no = @SeatNo AND status = 'AVAILABLE'
    )
        THROW 50010, 'Seat is already booked or does not exist.', 1;

    INSERT INTO bookings (flight_id, seat_no, passenger_id, fare, booked_at)
    VALUES (@FlightId, @SeatNo, @PassId, @Fare, GETDATE());

    UPDATE seats
    SET status = 'BOOKED'
    WHERE flight_id = @FlightId AND seat_no = @SeatNo;

    COMMIT TRAN;
    PRINT 'Seat booked successfully.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRAN;
    THROW;
END CATCH;

