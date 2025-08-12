CREATE TABLE Customers(
	customer_id SERIAL PRIMARY KEY,
	customer_name VARCHAR(50) NOT NULL,
	city VARCHAR(50) NOT NULL,
	state VARCHAR(50) NOT NULL,
	join_date DATE
);
CREATE TABLE Cars(
	car_id SERIAL PRIMARY KEY,
	model VARCHAR(100),
	brand VARCHAR(100),
	year INT,
	price NUMERIC(10,2),
	color VARCHAR(50),
	inventory_count INT
);
CREATE TABLE Salespersons(
	salesperson_id SERIAL PRIMARY KEY,
	name VARCHAR(100),
	department VARCHAR(100),
	hire_date DATE
);
CREATE TABLE Sales(
	sale_id SERIAL PRIMARY KEY,
	customer_id INT REFERENCES Customers(customer_id) ON DELETE CASCADE,
	car_id INT REFERENCES Cars(car_id) ON DELETE CASCADE,
	sale_date DATE DEFAULT current_date,
	sale_price NUMERIC(10,2),
	salesperson_id INT REFERENCES Salespersons(salesperson_id) ON DELETE SET NULL
);
CREATE TABLE ServiceRecords (
    record_id SERIAL PRIMARY KEY,
    car_id INT REFERENCES Cars(car_id) ON DELETE CASCADE,
    service_date DATE,
    service_type VARCHAR(100),
    cost NUMERIC(12, 2),
    technician_id INT
);

INSERT INTO Customers (customer_name, city, state, join_date) VALUES
('Ali Khan', 'Karachi', 'Sindh', '2021-03-12'),
('Sara Ahmed', 'Lahore', 'Punjab', '2020-07-25'),
('Omar Sheikh', 'Islamabad', 'Capital', '2022-01-18'),
('Fatima Noor', 'Multan', 'Punjab', '2019-11-05'),
('Hassan Raza', 'Quetta', 'Balochistan', '2021-09-30');

INSERT INTO Cars (Model, Brand, Year, Price, Color, Inventory_count) VALUES
('Civic', 'Honda', 2022, 4200000.00, 'White', 5),
('Corolla', 'Toyota', 2021, 3800000.00, 'Black', 7),
('Model S', 'Tesla', 2023, 12000000.00, 'Red', 2),
('City', 'Honda', 2020, 3200000.00, 'Silver', 6),
('Sportage', 'Kia', 2022, 6000000.00, 'Blue', 3),
('Elantra', 'Hyundai', 2021, 3500000.00, 'Gray', 4);

INSERT INTO Salespersons (Name, Department, Hire_Date) VALUES
('Ahmed Malik', 'Sales', '2018-05-14'),
('Zara Iqbal', 'Sales', '2020-02-20'),
('Bilal Hussain', 'Luxury Sales', '2019-09-10'),
('Nida Pervez', 'SUV Sales', '2021-04-01');

INSERT INTO Sales (customer_id, car_id, sale_date, sale_price, salesperson_id) VALUES
(1, 1, '2022-05-12', 4150000.00, 1),
(2, 2, '2021-08-30', 3750000.00, 2),
(3, 3, '2023-02-15', 11800000.00, 3),
(4, 4, '2020-12-10', 3100000.00, 1),
(5, 5, '2022-09-25', 5900000.00, 4),
(1, 6, '2023-05-18', 3400000.00, 2),
(2, 1, '2022-11-10', 4200000.00, 1),
(3, 2, '2023-06-15', 3800000.00, 2),
(4, 5, '2021-04-22', 6000000.00, 4),
(5, 4, '2023-01-14', 3150000.00, 1),
(1, 3, '2023-07-29', 11950000.00, 3),
(2, 6, '2022-03-08', 3450000.00, 2);


INSERT INTO ServiceRecords (Car_id, Service_Date, Service_Type, Cost, Technician_id) VALUES
(1, '2023-01-12', 'Oil Change', 8000.00, 101),
(2, '2022-07-05', 'Brake Replacement', 25000.00, 102),
(3, '2023-04-18', 'Battery Replacement', 180000.00, 103),
(4, '2021-03-22', 'Tire Replacement', 60000.00, 101),
(5, '2023-06-10', 'Engine Tune-up', 45000.00, 104),
(6, '2023-05-20', 'Oil Change', 8500.00, 101),
(1, '2022-09-12', 'AC Repair', 30000.00, 102),
(2, '2023-02-05', 'Suspension Repair', 55000.00, 103),
(5, '2021-12-22', 'Transmission Repair', 150000.00, 104),
(3, '2023-07-10', 'Software Update', 20000.00, 103);

SELECT * FROM Customers;
SELECT * FROM Cars;
SELECT * FROM Salespersons;
SELECT * FROM Sales;
SELECT * FROM ServiceRecords;

SELECT COUNT(customer_id) FROM Customers;

SELECT ROUND(AVG(sale_price)) FROM Sales;

SELECT MAX(sale_price) FROM Sales;

SELECT SUM(inventory_count) AS total FROM Cars;

SELECT MAX(sale_date) AS Recent FROM Sales;
SELECT MIN(sale_date) AS Earliest FROM Sales;


SELECT COUNT(car_id) FROM Cars
GROUP BY brand;

SELECT salesperson_id, SUM(sale_price) FROM Sales
GROUP BY Salesperson_id;

SELECT model, ROUND(AVG(Price)) FROM Cars
GROUP BY model;

SELECT service_type, ROUND(AVG(cost)) FROM ServiceRecords
GROUP BY service_type;

SELECT Brand, Color, COUNT(*) FROM Cars
GROUP BY Brand, Color;


SELECT Brand, COUNT(DISTINCT Model) FROM Cars
GROUP BY Brand
HAVING COUNT(DISTINCT Model) <= 1;


SELECT c.Model, COUNT(s.Car_id) AS TimesSold FROM Sales s
JOIN Cars c ON s.Car_id = c.Car_id
GROUP BY c.Model
HAVING COUNT(s.Car_id) < 5;

SELECT sp.Name, AVG(s.sale_price) AS AvgSalePrice FROM Sales s
JOIN Salespersons sp ON s.Salesperson_id = sp.Salesperson_id
GROUP BY sp.Name
HAVING AVG(s.sale_price) > 50000;


SELECT TO_CHAR(Sale_Date, 'YYYY-MM') AS Sale_Month, COUNT(*) AS Sales_Count FROM Sales
GROUP BY TO_CHAR(Sale_Date, 'YYYY-MM')
HAVING COUNT(*) < 20;

SELECT Service_Type, AVG(Cost) AS Avg_Cost FROM ServiceRecords
GROUP BY Service_Type
HAVING AVG(Cost) > 500;

