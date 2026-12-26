// Day 10 - Set 2: MongoDB 8.0 Change Stream on fraud_alerts inserts
// Requires local replica set (rs0)
use("bank_guard_db");

const stream = db.fraud_alerts.watch([{ $match: { operationType: "insert" } }]);
print("Watching fraud_alerts inserts... (Ctrl+C to stop)");

while (!stream.isExhausted()) {
  if (stream.hasNext()) {
    const evt = stream.next();
    printjson({ alertId: evt.documentKey._id, alert: evt.fullDocument, time: evt.clusterTime });
  }
}
