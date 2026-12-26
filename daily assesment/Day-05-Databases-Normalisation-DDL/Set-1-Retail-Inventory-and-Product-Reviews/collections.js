// Day 5 - Set 1: MongoDB 8.0 Product Reviews Collection with $jsonSchema Validator
use("retail_inventory_db");

db.createCollection("product_reviews", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["sku", "customerId", "rating", "createdAt"],
      properties: {
        sku: { bsonType: "string" },
        customerId: { bsonType: "string" },
        rating: { bsonType: "int", minimum: 1, maximum: 5 },
        comment: { bsonType: "string" },
        tags: { bsonType: "array", items: { bsonType: "string" } },
        createdAt: { bsonType: "date" }
      }
    }
  }
});

// CRUD Operations
db.product_reviews.insertMany([
  { sku: "SKU001", customerId: "CUST101", rating: 5, comment: "Fast relief", tags: ["effective"], createdAt: new Date() },
  { sku: "SKU002", customerId: "CUST102", rating: 4, comment: "Good value", tags: ["daily"], createdAt: new Date() }
]);

db.product_reviews.find({ sku: "SKU001" });
db.product_reviews.updateOne({ sku: "SKU002", customerId: "CUST102" }, { $set: { rating: 5 } });
db.product_reviews.deleteOne({ sku: "SKU001", customerId: "CUST101" });

