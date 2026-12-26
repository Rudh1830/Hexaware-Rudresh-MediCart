// Day 9 - Set 1: MongoDB 8.0 View for Order Status Counts
use("retail_fulfilment_db");

db.orders.insertMany([
  { orderNumber: "ORD-1001", status: "PENDING" },
  { orderNumber: "ORD-1002", status: "PENDING" },
  { orderNumber: "ORD-1003", status: "SHIPPED" },
  { orderNumber: "ORD-1004", status: "DELIVERED" }
]);

db.createView("vw_order_status_counts", "orders", [
  { $group: { _id: "$status", orderCount: { $sum: 1 } } },
  { $sort: { orderCount: -1 } }
]);

db.vw_order_status_counts.find().toArray();
