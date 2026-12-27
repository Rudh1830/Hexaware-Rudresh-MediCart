-- MediCart Sprint 1: MySQL 8 Schema (MediCartDB)
-- Note: Spec spelling 'Warehous' standardised to 'Warehouse' and 'Order' to 'Orders' (reserved keyword).

CREATE DATABASE IF NOT EXISTS MediCartDB;
USE MediCartDB;

CREATE TABLE IF NOT EXISTS Customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Warehouse (
    warehouse_id INT AUTO_INCREMENT PRIMARY KEY,
    warehouse_name VARCHAR(120) NOT NULL,
    city VARCHAR(80) NOT NULL
);

CREATE TABLE IF NOT EXISTS Medicine (
    medicine_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    manufacturer VARCHAR(120) NOT NULL,
    medicine_type ENUM('OTC', 'RX') NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    expiry_date DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS Stock (
    stock_id INT AUTO_INCREMENT PRIMARY KEY,
    warehouse_id INT NOT NULL,
    medicine_id INT NOT NULL,
    quantity_available INT NOT NULL CHECK (quantity_available >= 0),
    UNIQUE KEY uq_warehouse_medicine (warehouse_id, medicine_id),
    CONSTRAINT fk_stock_warehouse FOREIGN KEY (warehouse_id) REFERENCES Warehouse(warehouse_id),
    CONSTRAINT fk_stock_medicine FOREIGN KEY (medicine_id) REFERENCES Medicine(medicine_id)
);

CREATE TABLE IF NOT EXISTS Prescription (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    doctor_name VARCHAR(120) NOT NULL,
    issued_date DATE NOT NULL,
    status ENUM('Pending', 'Approved', 'Rejected') NOT NULL DEFAULT 'Pending',
    CONSTRAINT fk_rx_customer FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE IF NOT EXISTS Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    prescription_id INT NULL,
    total_amount DECIMAL(12,2) NOT NULL CHECK (total_amount >= 0),
    status ENUM('Placed', 'OnHoldVerification', 'Shipped', 'Cancelled') NOT NULL DEFAULT 'Placed',
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    CONSTRAINT fk_orders_prescription FOREIGN KEY (prescription_id) REFERENCES Prescription(prescription_id)
);
