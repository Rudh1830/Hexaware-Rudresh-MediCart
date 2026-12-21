# Day 8 – Set 2: Airline Seat Booking

## Problem Gist
An airline booking service must reserve a seat and insert the booking atomically—even when two customers select the same seat concurrently.

## Files & Tasks
- `booking_transaction.sql`: Atomic booking transaction under `SERIALIZABLE` isolation checking availability, inserting the booking, and updating seat status with `TRY...CATCH`.
- `ranking_report.sql`: CTE with `RANK()`, `DENSE_RANK()` by fare, and running revenue total using `SUM() OVER`.
- `booking_txn.js`: MongoDB session transaction updating seat status and inserting the booking document.

## Expected Output / Notes
- Under `SERIALIZABLE`, concurrent booking of the same seat is prevented (one succeeds, the other fails with a conflict or unavailable-seat error).
