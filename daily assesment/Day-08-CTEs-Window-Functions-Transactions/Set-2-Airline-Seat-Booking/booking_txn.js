// Day 8 - Set 2: MongoDB 8.0 Session Transaction for Seat Booking
const session = db.getMongo().startSession();
session.startTransaction();

try {
  const adb = session.getDatabase("airline_db");
  const seatRes = adb.seats.updateOne(
    { flightId: 101, seatNo: "12A", status: "AVAILABLE" },
    { $set: { status: "BOOKED" } }
  );
  if (seatRes.modifiedCount !== 1) throw new Error("Seat not available");

  adb.bookings.insertOne({
    flightId: 101,
    seatNo: "12A",
    passengerId: 5001,
    fare: 6500,
    bookedAt: new Date()
  });

  session.commitTransaction();
  print("Seat booking committed.");
} catch (err) {
  session.abortTransaction();
  print("Seat booking rolled back: " + err.message);
} finally {
  session.endSession();
}

