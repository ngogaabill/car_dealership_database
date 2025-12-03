DROP DATABASE IF EXISTS CarDealership;
CREATE DATABASE CarDealership;
USE CarDealership;


CREATE TABLE dealerships (
    dealership_id INT auto_increment PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    address VARCHAR(50) NOT NULL,
    phone VARCHAR(12)
);


CREATE TABLE vehicles (
    VIN VARCHAR(17) PRIMARY KEY,
    make VARCHAR(20) NOT NULL,
    model VARCHAR(20) NOT NULL,
    year INT NOT NULL,
    color VARCHAR(20),
    mileage INT,
    price DECIMAL(10,2) NOT NULL,
    sold BOOLEAN DEFAULT FALSE,
    dealership_id INT,
	FOREIGN KEY(dealership_id) REFERENCES dealerships(dealership_id)
);


CREATE TABLE inventory (
    dealership_id INT,
    VIN VARCHAR(17),
    
    PRIMARY KEY (VIN),
    
    FOREIGN KEY (dealership_id) REFERENCES dealerships(dealership_id),
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN)
);

CREATE TABLE sales_contracts (
    contract_id INT AUTO_INCREMENT PRIMARY KEY,
    VIN VARCHAR(17) NOT NULL,
    customer_name VARCHAR(50) NOT NULL,
    date_sold DATE NOT NULL,
    sale_price DECIMAL(10,2) NOT NULL,
    dealership_id INT NOT NULL,
    
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN),
    FOREIGN KEY (dealership_id) REFERENCES dealerships(dealership_id)
);

CREATE TABLE lease_contracts (
    lease_id INT AUTO_INCREMENT PRIMARY KEY,
    VIN VARCHAR(17) NOT NULL,
    customer_name VARCHAR(50) NOT NULL,
    monthly_payment DECIMAL(10,2) NOT NULL,
    term_months INT NOT NULL,
    start_date DATE NOT NULL,
    dealership_id INT NOT NULL,
    
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN),
    FOREIGN KEY (dealership_id) REFERENCES dealerships(dealership_id)
);


INSERT INTO dealerships (name, address, phone) VALUES
('AutoWorld', '123 Main St', '555-111-2222'),
('Premium Motors', '987 Elm St', '555-333-4444'),
('Budget Cars', '55 Pine Ave', '555-777-8888');

INSERT INTO vehicles (VIN, make, model, year, color, mileage, price, SOLD, dealership_id) VALUES
('1HGCM82633A000001', 'Honda', 'Civic', 2019, 'Blue', 34000, 18000, FALSE,1),
('2FAFP71W85X100002', 'Ford', 'Mustang', 2020, 'Red', 12000, 32000, FALSE,1),
('JH4KA8170MC000003', 'Acura', 'Legend', 2021, 'Black', 8000, 40000, TRUE,2),
('5YJ3E1EA7JF000004', 'Tesla', 'Model 3', 2022, 'White', 5000, 51000, FALSE,3);

INSERT INTO inventory (dealership_id, VIN) VALUES
(1, '1HGCM82633A000001'),
(1, '2FAFP71W85X100002'),
(2, 'JH4KA8170MC000003'),
(3, '5YJ3E1EA7JF000004');

INSERT INTO sales_contracts (VIN, customer_name, date_sold, sale_price, dealership_id) VALUES
('JH4KA8170MC000003', 'John Smith', '2023-05-20', 39000, 2);

INSERT INTO lease_contracts (VIN, customer_name, monthly_payment, term_months, start_date, dealership_id) VALUES
('5YJ3E1EA7JF000004', 'Lisa Brown', 699.00, 36, '2023-06-01', 3);