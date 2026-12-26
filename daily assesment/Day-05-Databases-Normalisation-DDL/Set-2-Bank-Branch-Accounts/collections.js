// Day 5 - Set 2: MongoDB 8.0 Capped Collection for Customer Activity Logs
use("bank_branch_db");

db.createCollection("customer_activity_logs", {
  capped: true,
  size: 1048576, // 1 MB
  max: 1000
});

const logs = Array.from({ length: 20 }, (_, i) => ({
  customerId: i % 2 === 0 ? "CUST-01" : "CUST-02",
  eventType: i % 3 === 0 ? "LOGIN" : "TXN_VIEW",
  ipAddress: `10.0.0.${i + 1}`,
  timestamp: new Date(Date.now() - (20 - i) * 60000)
}));

db.customer_activity_logs.insertMany(logs);

// Last 5 login events for CUST-01
db.customer_activity_logs
  .find({ customerId: "CUST-01", eventType: "LOGIN" })
  .sort({ timestamp: -1 })
  .limit(5);

