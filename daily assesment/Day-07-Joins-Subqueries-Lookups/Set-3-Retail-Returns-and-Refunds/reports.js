// Day 7 - Set 3: MongoDB 8.0 $lookup Pipelines on returns_feedback
use("retail_returns_db");

// 1. Returns joined with customer feedback
db.returns.aggregate([
  { $lookup: { from: "returns_feedback", localField: "_id", foreignField: "returnId", as: "feedback" } }
]);

// 2. Stores with refund totals
db.stores.aggregate([
  { $lookup: { from: "refunds", localField: "_id", foreignField: "storeId", as: "refunds" } },
  { $addFields: { totalRefunded: { $sum: "$refunds.amount" } } }
]);

// 3. Feedback grouped by reason code
db.returns_feedback.aggregate([
  { $group: { _id: "$reasonCode", count: { $sum: 1 }, avgRating: { $avg: "$satisfaction" } } },
  { $sort: { count: -1 } }
]);

