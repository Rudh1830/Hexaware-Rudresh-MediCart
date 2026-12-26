// Day 10 - Set 1: MongoDB 8.0 Change Stream on products price changes
// Prerequisite: mongod must run as a replica set (see pitfalls_note.md)
use("price_audit_db");

const pipeline = [
  {
    $match: {
      operationType: "update",
      "updateDescription.updatedFields.selling_price": { $exists: true }
    }
  }
];

const changeStream = db.products.watch(pipeline, { fullDocument: "updateLookup" });
print("Watching products.selling_price changes... (Ctrl+C to stop)");

while (!changeStream.isExhausted()) {
  if (changeStream.hasNext()) {
    const evt = changeStream.next();
    printjson({
      productId: evt.documentKey._id,
      newPrice: evt.updateDescription.updatedFields.selling_price,
      updatedAt: evt.clusterTime
    });
  }
}
