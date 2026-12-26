// Day 6 - Set 1: MongoDB 8.0 Aggregation Pipelines
use("retail_sales_db");

// 1. Month-wise sales
db.orders.aggregate([
  { $match: { status: { $ne: "CANCELLED" } } },
  { $group: { _id: { $dateToString: { format: "%Y-%m", date: "$orderDate" } }, monthlySales: { $sum: "$totalAmount" } } },
  { $sort: { _id: 1 } }
]);

// 2. Top products by revenue
db.order_items.aggregate([
  { $group: { _id: "$productName", revenue: { $sum: { $multiply: ["$qty", "$unitPrice"] } } } },
  { $sort: { revenue: -1 } },
  { $limit: 5 }
]);

// 3. Average basket value per city
db.orders.aggregate([
  { $group: { _id: "$city", avgBasket: { $avg: "$totalAmount" } } },
  { $sort: { avgBasket: -1 } }
]);

