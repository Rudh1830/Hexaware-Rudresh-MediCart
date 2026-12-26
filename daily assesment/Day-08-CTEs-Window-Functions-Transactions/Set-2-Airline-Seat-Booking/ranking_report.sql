-- Day 8 - Set 2: Ranking Report with CTE, RANK, DENSE_RANK and Running Total
WITH FlightBookings AS (
    SELECT
        flight_id,
        passenger_id,
        fare,
        booked_at,
        RANK() OVER (PARTITION BY flight_id ORDER BY fare DESC) AS fare_rank,
        DENSE_RANK() OVER (PARTITION BY flight_id ORDER BY fare DESC) AS fare_dense_rank,
        SUM(fare) OVER (PARTITION BY flight_id ORDER BY booked_at, passenger_id
                        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_revenue
    FROM bookings
)
SELECT flight_id, passenger_id, fare, fare_rank, fare_dense_rank, running_revenue
FROM FlightBookings
ORDER BY flight_id, fare_rank;

