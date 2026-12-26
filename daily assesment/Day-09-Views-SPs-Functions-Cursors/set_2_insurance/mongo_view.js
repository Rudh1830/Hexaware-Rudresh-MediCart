// Day 9 - Set 2: MongoDB 8.0 View for Unresolved Complaints
use("insurance_renewal_db");

db.customer_communications.insertMany([
  { customerId: "CUST-1", type: "COMPLAINT", status: "OPEN", message: "Delayed renewal receipt" },
  { customerId: "CUST-2", type: "COMPLAINT", status: "RESOLVED", message: "Wrong email fixed" },
  { customerId: "CUST-3", type: "INQUIRY", status: "OPEN", message: "Asking about NCB" }
]);

db.createView("vw_unresolved_complaints", "customer_communications", [
  { $match: { type: "COMPLAINT", status: { $ne: "RESOLVED" } } },
  { $project: { _id: 0, customerId: 1, status: 1, message: 1 } }
]);

db.vw_unresolved_complaints.find().toArray();
