
DROP TABLE IF EXISTS Delivery_Route CASCADE;
DROP TABLE IF EXISTS Delivery_Items CASCADE;
DROP TABLE IF EXISTS Deliveries CASCADE;
DROP TABLE IF EXISTS Vehicles CASCADE;
DROP TABLE IF EXISTS Drivers CASCADE;

CREATE TABLE IF NOT EXISTS Drivers (
    driver_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    start_date DATE
);

CREATE TABLE IF NOT EXISTS Vehicles (
    vehicle_id SERIAL PRIMARY KEY,
    type VARCHAR(50),
    license_plate VARCHAR(20),
    assigned_driver_id INT REFERENCES Drivers(driver_id)
);

CREATE TABLE IF NOT EXISTS Deliveries (
    delivery_id SERIAL PRIMARY KEY,
    order_id INT,
    delivery_date DATE NOT NULL,
    status VARCHAR(50) DEFAULT 'Pending',
    driver_id INT REFERENCES Drivers(driver_id),
    vehicle_id INT REFERENCES Vehicles(vehicle_id),
    notes TEXT
);

CREATE TABLE IF NOT EXISTS Delivery_Items (
    delivery_item_id SERIAL PRIMARY KEY,
    delivery_id INT REFERENCES Deliveries(delivery_id),
    item_name VARCHAR(100) NOT NULL,
    quantity INT DEFAULT 1
);

CREATE TABLE IF NOT EXISTS Delivery_Route (
    route_id SERIAL PRIMARY KEY,
    delivery_id INT REFERENCES Deliveries(delivery_id),
    stop_number INT,
    address VARCHAR(255) NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_deliveries_driver ON Deliveries(driver_id);
CREATE INDEX IF NOT EXISTS idx_deliveries_vehicle ON Deliveries(vehicle_id);
CREATE INDEX IF NOT EXISTS idx_delivery_items_delivery ON Delivery_Items(delivery_id);
CREATE INDEX IF NOT EXISTS idx_route_delivery ON Delivery_Route(delivery_id);


INSERT INTO Drivers (name, phone, start_date) VALUES
('David Cohen', '0501111111', '2025-01-01'),
('Maya Levi', '0502222222', '2025-02-01'),
('Itay Shalev', '0503333333', '2025-03-01'),
('Noam Ben', '0504444444', '2025-04-01'),
('Yael Amir', '0505555555', '2025-05-01');

INSERT INTO Vehicles (type, license_plate, assigned_driver_id) VALUES
('Van', '123-45-678', 1),
('Bike', '234-56-789', 2),
('Car', '345-67-890', 3);

INSERT INTO Deliveries (order_id, delivery_date, status, driver_id, vehicle_id, notes) VALUES
(1, '2025-11-18', 'Pending', 1, 1, 'Delivery 1'),
(2, '2025-11-18', 'Pending', 2, 2, 'Delivery 2'),
(3, '2025-11-18', 'Pending', 3, 3, 'Delivery 3'),
(4, '2025-11-19', 'Pending', 1, 1, 'Delivery 4'),
(5, '2025-11-19', 'Pending', 2, 2, 'Delivery 5'),
(6, '2025-11-19', 'Pending', 3, 3, 'Delivery 6'),
(7, '2025-11-20', 'Pending', 1, 1, 'Delivery 7'),
(8, '2025-11-20', 'Pending', 2, 2, 'Delivery 8'),
(9, '2025-11-20', 'Pending', 3, 3, 'Delivery 9'),
(10, '2025-11-21', 'Pending', 1, 1, 'Delivery 10'),
(11, '2025-11-21', 'Pending', 2, 2, 'Delivery 11'),
(12, '2025-11-21', 'Pending', 3, 3, 'Delivery 12'),
(13, '2025-11-22', 'Pending', 1, 1, 'Delivery 13'),
(14, '2025-11-22', 'Pending', 2, 2, 'Delivery 14'),
(15, '2025-11-22', 'Pending', 3, 3, 'Delivery 15'),
(16, '2025-11-23', 'Pending', 1, 1, 'Delivery 16'),
(17, '2025-11-23', 'Pending', 2, 2, 'Delivery 17'),
(18, '2025-11-23', 'Pending', 3, 3, 'Delivery 18'),
(19, '2025-11-24', 'Pending', 1, 1, 'Delivery 19'),
(20, '2025-11-24', 'Pending', 2, 2, 'Delivery 20');

INSERT INTO Delivery_Items (delivery_id, item_name, quantity) VALUES
(1, 'Croissant', 5),
(1, 'Baguette', 3),
(2, 'Muffin', 10),
(2, 'Cookie', 12),
(3, 'Bread', 7),
(3, 'Pretzel', 4),
(4, 'Bagel', 8),
(4, 'Donut', 6),
(5, 'Croissant', 10),
(5, 'Baguette', 2),
(6, 'Muffin', 5),
(6, 'Cookie', 10),
(7, 'Bread', 9),
(7, 'Pretzel', 3),
(8, 'Bagel', 7),
(8, 'Donut', 4),
(9, 'Croissant', 6),
(9, 'Baguette', 5),
(10, 'Muffin', 8),
(10, 'Cookie', 6),
(11, 'Bread', 7),
(11, 'Pretzel', 5),
(12, 'Bagel', 8),
(12, 'Donut', 2),
(13, 'Croissant', 4),
(13, 'Baguette', 7),
(14, 'Muffin', 6),
(14, 'Cookie', 9),
(15, 'Bread', 3),
(15, 'Pretzel', 7),
(16, 'Bagel', 5),
(16, 'Donut', 6),
(17, 'Croissant', 9),
(17, 'Baguette', 2),
(18, 'Muffin', 4),
(18, 'Cookie', 8),
(19, 'Bread', 6),
(19, 'Pretzel', 4),
(20, 'Bagel', 7);

INSERT INTO Delivery_Route (delivery_id, stop_number, address) VALUES
(1, 1, '1 Main St'),
(1, 2, '2 Second St'),
(2, 1, '3 Third St'),
(2, 2, '4 Fourth St'),
(3, 1, '5 Fifth St'),
(3, 2, '6 Sixth St'),
(4, 1, '7 Seventh St'),
(4, 2, '8 Eighth St'),
(5, 1, '9 Ninth St'),
(5, 2, '10 Tenth St'),
(6, 1, '11 Eleventh St'),
(6, 2, '12 Twelfth St'),
(7, 1, '13 Thirteenth St'),
(7, 2, '14 Fourteenth St'),
(8, 1, '15 Fifteenth St'),
(8, 2, '16 Sixteenth St'),
(9, 1, '17 Seventeenth St'),
(9, 2, '18 Eighteenth St'),
(10, 1, '19 Nineteenth St'),
(10, 2, '20 Twentieth St');

