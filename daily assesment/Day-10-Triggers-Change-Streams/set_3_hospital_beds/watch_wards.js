// Day 10 - Set 3: MongoDB 8.0 Change Stream on critical ward_alerts
// Requires local replica set (rs0)
use("hospital_beds_db");

const pipeline = [
  { $match: { operationType: "insert", "fullDocument.severity": "critical" } }
];

const stream = db.ward_alerts.watch(pipeline);
print("Watching critical ward_alerts... (Ctrl+C to stop)");

while (!stream.isExhausted()) {
  if (stream.hasNext()) {
    const evt = stream.next();
    printjson({ ward: evt.fullDocument.ward, time: evt.clusterTime });
  }
}
