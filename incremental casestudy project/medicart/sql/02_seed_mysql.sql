-- MediCart Sprint 1: Seed Data (MySQL 8)
-- Seeds 10+ rows per entity and 210 rows in Stock (10 warehouses x 21 medicines) via CROSS JOIN.
USE MediCartDB;

INSERT INTO Customer (full_name, email, phone) VALUES
('Rudresh S', 'rudresh@medicart.in', '9800000001'), ('Ananya K', 'ananya@medicart.in', '9800000002'),
('Karthik R', 'karthik@medicart.in', '9800000003'), ('Meera N', 'meera@medicart.in', '9800000004'),
('Vikram P', 'vikram@medicart.in', '9800000005'), ('Priya S', 'priya@medicart.in', '9800000006'),
('Arjun M', 'arjun@medicart.in', '9800000007'), ('Divya L', 'divya@medicart.in', '9800000008'),
('Rohan T', 'rohan@medicart.in', '9800000009'), ('Sneha V', 'sneha@medicart.in', '9800000010');

INSERT INTO Warehouse (warehouse_name, city) VALUES
('WH-Chennai', 'Chennai'), ('WH-Mumbai', 'Mumbai'), ('WH-Delhi', 'Delhi'),
('WH-Bengaluru', 'Bengaluru'), ('WH-Hyderabad', 'Hyderabad'), ('WH-Pune', 'Pune'),
('WH-Kolkata', 'Kolkata'), ('WH-Jaipur', 'Jaipur'), ('WH-Kochi', 'Kochi'), ('WH-Ahmedabad', 'Ahmedabad');

INSERT INTO Medicine (name, manufacturer, medicine_type, price, expiry_date) VALUES
('Paracetamol 500mg', 'Apollo', 'OTC', 35.00, '2027-06-30'),
('Vitamin C 1000mg', 'Cipla', 'OTC', 120.00, '2027-08-31'),
('Cetirizine 10mg', 'Sun Pharma', 'OTC', 45.00, '2027-05-15'),
('ORS Sachet', 'Dr Reddy', 'OTC', 22.00, '2027-10-01'),
('Ibuprofen 400mg', 'Lupin', 'OTC', 50.00, '2027-04-20'),
('Calcium D3', 'Abbott', 'OTC', 180.00, '2027-09-10'),
('Cough Syrup', 'Himalaya', 'OTC', 95.00, '2027-03-31'),
('Antacid Gel', 'Glenmark', 'OTC', 110.00, '2027-07-25'),
('Bandage Roll', 'BioCare', 'OTC', 40.00, '2028-01-01'),
('Eye Drops', 'Zydus', 'OTC', 85.00, '2027-02-28'),
('Thermometer', 'Abbott', 'OTC', 299.00, '2029-12-31'),
('Amoxicillin 500mg', 'Cipla', 'RX', 145.00, '2027-01-31'),
('Azithromycin 500mg', 'Sun Pharma', 'RX', 130.00, '2027-03-15'),
('Metformin 500mg', 'Dr Reddy', 'RX', 65.00, '2027-06-15'),
('Amlodipine 5mg', 'Lupin', 'RX', 55.00, '2027-08-15'),
('Atorvastatin 10mg', 'Apollo', 'RX', 90.00, '2027-09-30'),
('Losartan 50mg', 'Zydus', 'RX', 75.00, '2027-05-31'),
('Omeprazole 20mg', 'Glenmark', 'RX', 60.00, '2027-07-10'),
('Insulin Pen', 'Abbott', 'RX', 650.00, '2027-01-20'),
('Montelukast 10mg', 'Cipla', 'RX', 115.00, '2027-04-30'),
('Levothyroxine 50mcg', 'Sun Pharma', 'RX', 80.00, '2027-11-30');

-- Generate 10 * 21 = 210 Stock rows deterministically
INSERT INTO Stock (warehouse_id, medicine_id, quantity_available)
SELECT w.warehouse_id, m.medicine_id, 25 + ((w.warehouse_id * 7 + m.medicine_id * 3) % 100)
FROM Warehouse w
CROSS JOIN Medicine m;

INSERT INTO Prescription (customer_id, doctor_name, issued_date, status) VALUES
(1, 'Dr. Rao', '2026-10-01', 'Approved'), (2, 'Dr. Nair', '2026-10-02', 'Approved'),
(3, 'Dr. Iyer', '2026-10-03', 'Pending'),  (4, 'Dr. Singh', '2026-10-04', 'Pending'),
(5, 'Dr. Menon', '2026-10-05', 'Rejected'),(6, 'Dr. Rao', '2026-10-06', 'Approved'),
(7, 'Dr. Kapoor', '2026-10-07', 'Pending'),(8, 'Dr. Das', '2026-10-08', 'Approved'),
(9, 'Dr. Shah', '2026-10-09', 'Pending'), (10, 'Dr. Verma', '2026-10-10', 'Approved');

INSERT INTO Orders (customer_id, prescription_id, total_amount, status) VALUES
(1, 1, 215.00, 'Shipped'), (2, 2, 130.00, 'Placed'), (3, NULL, 120.00, 'Placed'),
(4, NULL, 70.00, 'Shipped'), (5, NULL, 95.00, 'Placed'), (6, 6, 650.00, 'Shipped'),
(7, NULL, 299.00, 'Placed'), (8, 8, 145.00, 'Placed'), (9, NULL, 45.00, 'Cancelled'),
(10, 10, 115.00, 'Shipped');
