// Day 5 - Set 3: MongoDB 8.0 Clinical Notes (Variable Shape Documents)
use("hospital_records_db");

db.createCollection("clinical_notes", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["patientId", "diagnosis", "recordedAt"],
      properties: {
        patientId: { bsonType: "string" },
        diagnosis: { bsonType: "string" },
        recordedAt: { bsonType: "date" }
      }
    }
  }
});

// Two different document shapes
db.clinical_notes.insertMany([
  { patientId: "P-101", diagnosis: "Hypertension", bp: "140/90", meds: ["Amlodipine"], recordedAt: new Date() },
  { patientId: "P-102", diagnosis: "Sprain", imaging: { type: "X-Ray", finding: "No fracture" }, recordedAt: new Date() }
]);

db.clinical_notes.find({ diagnosis: "Hypertension" });

