-- Day 5 - Set 1: Retail Inventory and Product Reviews (SQL Server 2025)
-- Normalised to 3NF: Categories, Suppliers, Warehouses, Products, Inventory

CREATE DATABASE RetailInventoryDB;
GO
USE RetailInventoryDB;
GO

CREATE TABLE Categories (
    category_id INT IDENTITY(1,1) PRIMARY KEY,
    category_name NVARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Suppliers (
    supplier_id INT IDENTITY(1,1) PRIMARY KEY,
    supplier_name NVARCHAR(150) NOT NULL,
    supplier_phone VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE Warehouses (
    warehouse_id INT IDENTITY(1,1) PRIMARY KEY,
    warehouse_name NVARCHAR(100) NOT NULL UNIQUE,
    location NVARCHAR(100) NOT NULL
);

CREATE TABLE Products (
    sku VARCHAR(30) PRIMARY KEY,
    product_name NVARCHAR(150) NOT NULL,
    category_id INT NOT NULL,
    supplier_id INT NOT NULL,
    reorder_level INT NOT NULL DEFAULT 10 CHECK (reorder_level >= 0),
    is_discontinued BIT NOT NULL DEFAULT 0,
    CONSTRAINT FK_Products_Categories FOREIGN KEY (category_id) REFERENCES Categories(category_id) ON DELETE NO ACTION,
    CONSTRAINT FK_Products_Suppliers FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id) ON DELETE NO ACTION
);

CREATE TABLE Inventory (
    inventory_id INT IDENTITY(1,1) PRIMARY KEY,
    sku VARCHAR(30) NOT NULL,
    warehouse_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity >= 0),
    CONSTRAINT UQ_Inventory_Sku_Warehouse UNIQUE (sku, warehouse_id),
    CONSTRAINT FK_Inventory_Products FOREIGN KEY (sku) REFERENCES Products(sku) ON DELETE CASCADE,
    CONSTRAINT FK_Inventory_Warehouses FOREIGN KEY (warehouse_id) REFERENCES Warehouses(warehouse_id) ON DELETE CASCADE
);

