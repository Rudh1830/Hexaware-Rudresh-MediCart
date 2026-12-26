// Day 9 - Set 3: MongoDB 8.0 View for Unread Notification Count per Subscriber
use("telecom_prepaid_db");

db.notification_log.insertMany([
  { subscriberId: 1, message: "Balance low", read: false },
  { subscriberId: 1, message: "Plan expiring soon", read: false },
  { subscriberId: 1, message: "Recharge successful", read: true },
  { subscriberId: 3, message: "Balance low", read: false }
]);

db.createView("vw_unread_notifications", "notification_log", [
  { $match: { read: false } },
  { $group: { _id: "$subscriberId", unreadCount: { $sum: 1 } } },
  { $sort: { unreadCount: -1 } }
]);

db.vw_unread_notifications.find().toArray();
