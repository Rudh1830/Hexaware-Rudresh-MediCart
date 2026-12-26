// Day 8 - Set 1: MongoDB 8.0 Multi-Document Transaction for Funds Transfer
const session = db.getMongo().startSession();
session.startTransaction();

try {
  const accounts = session.getDatabase("bank_db").accounts;
  const src = accounts.findOne({ _id: 1, status: "ACTIVE", balance: { $gte: 5000 } });
  if (!src) throw new Error("Insufficient balance or inactive account");

  accounts.updateOne({ _id: 1 }, { $inc: { balance: -5000 } });
  accounts.updateOne({ _id: 2 }, { $inc: { balance: 5000 } });

  session.commitTransaction();
  print("MongoDB funds transfer committed.");
} catch (err) {
  session.abortTransaction();
  print("Transaction aborted: " + err.message);
} finally {
  session.endSession();
}

