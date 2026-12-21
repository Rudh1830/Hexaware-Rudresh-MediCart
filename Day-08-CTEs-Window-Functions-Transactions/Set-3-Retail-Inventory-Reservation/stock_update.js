// Day 8 - Set 3: MongoDB Single-Document Atomic Update using $inc
use("retail_inventory_db");

// Safe single-document atomic stock decrement (no multi-doc transaction needed)
const res = db.products.updateOne(
  { _id: "SKU001", stockQty: { $gte: 5 } },
  { $inc: { stockQty: -5 } }
);
printjson(res);

