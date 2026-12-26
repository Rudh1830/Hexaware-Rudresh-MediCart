// Day 6 - Set 3: MongoDB 8.0 Aggregation Pipelines on usage_events
use("telecom_db");

// 1. Hourly usage count
db.usage_events.aggregate([
  { $group: { _id: { $hour: "$eventTime" }, events: { $sum: 1 } } },
  { $sort: { _id: 1 } }
]);

// 2. Average session length (minutes)
db.usage_events.aggregate([
  { $group: { _id: "$eventType", avgDurationMin: { $avg: "$durationMinutes" } } }
]);

// 3. Busiest cell tower
db.usage_events.aggregate([
  { $group: { _id: "$cellTowerId", totalSessions: { $sum: 1 } } },
  { $sort: { totalSessions: -1 } },
  { $limit: 1 }
]);

