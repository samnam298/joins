DROP DATABASE IF EXISTS dealership;
CREATE DATABASE dealership;
USE dealership;

-- Dealerships table
CREATE TABLE dealerships (
    dealership_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    address VARCHAR(50),
    phone VARCHAR(12)
);

-- Vehicles table
CREATE TABLE vehicles (
    VIN VARCHAR(20) PRIMARY KEY,
    make VARCHAR(30),
    model VARCHAR(30),
    vehicleType VARCHAR(30),
    price DECIMAL(10,2),
    sold BOOLEAN DEFAULT 0
);

-- Inventory table
CREATE TABLE inventory (
    dealership_id INT,
    VIN VARCHAR(20),
    FOREIGN KEY (dealership_id) REFERENCES dealerships(dealership_id),
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN)
);

-- Sales contracts table
CREATE TABLE sales_contracts (
    contract_id INT AUTO_INCREMENT PRIMARY KEY,
    VIN VARCHAR(20),
    sale_date DATE,
    price DECIMAL(10,2),
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN)
);

-- Sample dealerships
INSERT INTO dealerships (name, address, phone) VALUES
('AutoMax Philly', '123 Main St, Philadelphia, USA', '215-000-1111'),
('DriveTime Center City', '450 Market St, Philadelphia, USA', '215-550-9988');

-- Sample vehicles
INSERT INTO vehicles (VIN, make, model, vehicleType, price, sold) VALUES
('VIN111', 'Toyota', 'Camry', 'Sedan', 25000, 0),
('VIN222', 'Honda', 'Civic', 'Sedan', 22000, 1),
('VIN333', 'Ford', 'Mustang', 'Coupe', 35000, 0);

-- Sample inventory mapping
INSERT INTO inventory (dealership_id, VIN) VALUES
(1, 'VIN111'),
(1, 'VIN222'),
(2, 'VIN333');

-- Sample sales
INSERT INTO sales_contracts (VIN, sale_date, price) VALUES
('VIN222', '2024-05-11', 21500);
