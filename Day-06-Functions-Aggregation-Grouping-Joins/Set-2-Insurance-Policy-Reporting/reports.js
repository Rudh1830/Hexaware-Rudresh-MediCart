// Day 6 - Set 2: MongoDB 8.0 Aggregation Pipelines on claims_notes
use("insurance_db");

// 1. Claims per status
db.claims_notes.aggregate([
  { $group: { _id: "$status", count: { $sum: 1 } } },
  { $sort: { count: -1 } }
]);

// 2. Average settlement time (days)
db.claims_notes.aggregate([
  { $match: { status: "SETTLED" } },
  { $group: { _id: null, avgSettlementDays: { $avg: "$settlementDays" } } }
]);

// 3. Top 3 damage categories
db.claims_notes.aggregate([
  { $group: { _id: "$damageCategory", totalClaims: { $sum: 1 } } },
  { $sort: { totalClaims: -1 } },
  { $limit: 3 }
]);

