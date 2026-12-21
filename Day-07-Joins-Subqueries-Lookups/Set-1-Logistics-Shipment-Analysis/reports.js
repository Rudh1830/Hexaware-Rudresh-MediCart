// Day 7 - Set 1: MongoDB 8.0 $lookup Pipelines
use("logistics_db");

// 1. Shipments with delivery events
db.shipments.aggregate([
  { $lookup: { from: "delivery_events", localField: "_id", foreignField: "shipmentId", as: "events" } }
]);

// 2. Customers with their shipments
db.customers.aggregate([
  { $lookup: { from: "shipments", localField: "_id", foreignField: "customerId", as: "shipments" } }
]);

// 3. Carriers with delay statistics
db.carriers.aggregate([
  { $lookup: { from: "shipments", localField: "_id", foreignField: "carrierId", as: "shipments" } },
  { $addFields: { avgDelayDays: { $avg: "$shipments.delayDays" }, shipmentCount: { $size: "$shipments" } } }
]);

