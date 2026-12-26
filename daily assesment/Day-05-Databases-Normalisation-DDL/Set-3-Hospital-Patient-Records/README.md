# Day 5 – Set 3: Hospital Patient Records and Clinical Notes

## Problem Gist
A hospital stores visits in one wide sheet. Normalizing separates `Departments`, `Doctors`, `Patients`, `Visits`, and `Billing`, while variable-structure clinical notes are stored in MongoDB 8.0.

## Files & Tasks
- `schema.sql`: Creates `HospitalRecordsDB` with constraints for valid visit dates, non-negative bills, default status `'Open'`, and `ALTER TABLE` to add `insurance_id`.
- `seed_data.sql`: Inserts sample hospital records and queries monthly visits and `Cardio%` doctors using `WHERE` and `LIKE`.
- `collections.js`: Creates `clinical_notes` with schema validation, inserts two different document shapes, and queries by `diagnosis`.

## Expected Output / Notes
- Visits in the current month and doctors in Cardiology are returned cleanly.
- MongoDB stores both BP/medication notes and imaging notes in the same collection without sparse NULL columns.
