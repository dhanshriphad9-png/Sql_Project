create database uber_db;
use uber_db;
-- tables--
/* 
----  here we will create 5 tables  ----
------ 1.Driver info table : --------
*/
CREATE TABLE Drivers (
    driver_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    phone VARCHAR(15),
    email VARCHAR(100),
    license_no VARCHAR(50),
    rating DECIMAL(2,1)
);
-------- 2.vehicle info table ------
CREATE TABLE Vehicles (
    vehicle_id INT AUTO_INCREMENT PRIMARY KEY,
    driver_id INT,
    model VARCHAR(100),
    plate_number VARCHAR(20),
    capacity INT,
    FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id)
);
-------- 3.Rider info/user table -------
CREATE TABLE Riders (
    rider_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    phone VARCHAR(15),
    email VARCHAR(100)
);
-------- 4. Ride/tripe table -------
CREATE TABLE Trips (
    trip_id INT AUTO_INCREMENT PRIMARY KEY,
    driver_id INT,
    rider_id INT,
    vehicle_id INT,
    start_location VARCHAR(255),
    end_location VARCHAR(255),
    trip_date DATETIME,
    fare DECIMAL(10,2),
    status ENUM('Completed', 'Cancelled', 'Ongoing'),
    FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id),
    FOREIGN KEY (rider_id) REFERENCES Riders(rider_id),
    FOREIGN KEY (vehicle_id) REFERENCES Vehicles(vehicle_id)
);

-------- 5.payment info table ---------
CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    trip_id INT,
    amount DECIMAL(10,2),
    method ENUM('Cash', 'Card', 'UPI'),
    payment_date DATETIME,
    FOREIGN KEY (trip_id) REFERENCES Trips(trip_id)
);
 -------- now we insert a recordes insides a table -----------
 -- insert into Driver Table ----
 INSERT INTO Drivers (name, phone, email, license_no, rating)
VALUES 
('John Doe', '9876543210', 'john@uber.com', 'DL12345', 4.8),
('Alice Singh', '8765432109', 'alice@uber.com', 'DL54321', 4.6),
('Ravi Kumar','9876500003','ravi3@uber.com','DL10003',4.6),
('Sneha Sharma','9876500004','sneha4@uber.com','DL10004',4.9),
('Ankit Mehta','9876500005','ankit5@uber.com','DL10005',4.5),
('Priya Joshi','9876500006','priya6@uber.com','DL10006',4.7),
('Vikram Patil','9876500007','vikram7@uber.com','DL10007',4.8),
('Neha Reddy','9876500008','neha8@uber.com','DL10008',4.6),
('Amit Sharma','9876500009','amit9@uber.com','DL10009',4.7),
('Ritika Singh','9876500010','ritika10@uber.com','DL10010',4.9),
('Karan Kumar','9876500011','karan11@uber.com','DL10011',4.5),
('Sanya Mehta','9876500012','sanya12@uber.com','DL10012',4.6),
('Rahul Jain','9876500013','rahul13@uber.com','DL10013',4.8),
('Pooja Sharma','9876500014','pooja14@uber.com','DL10014',4.7),
('Vishal Reddy','9876500015','vishal15@uber.com','DL10015',4.6),
('Tina Kapoor','9876500016','tina16@uber.com','DL10016',4.8),
('Manish Singh','9876500017','manish17@uber.com','DL10017',4.7),
('Divya Sharma','9876500018','divya18@uber.com','DL10018',4.9),
('Siddharth Mehta','9876500019','siddharth19@uber.com','DL10019',4.5),
('Rashmi Joshi','9876500020','rashmi20@uber.com','DL10020',4.6),
('Aditya Kumar','9876500021','aditya21@uber.com','DL10021',4.7),
('Neelam Reddy','9876500022','neelam22@uber.com','DL10022',4.8);
select * from  Drivers;
-- insert into vehicles Table ----
INSERT INTO Vehicles (driver_id, model, plate_number)
VALUES (1, 'Toyota Prius', 'MH12AB1234'),
(2,'Honda City','MH12AA1002'),
(3,'Maruti Dzire','MH12AA1003'),
(4,'Hyundai i20','MH12AA1004'),
(5,'Tata Nexon','MH12AA1005'),
(6,'Honda Civic','MH12AA1006'),
(7,'Toyota Corolla','MH12AA1007'),
(8,'Kia Seltos','MH12AA1008'),
(9,'Hyundai Creta','MH12AA1009'),
(10,'Maruti Baleno','MH12AA1010'),
(11,'Toyota Innova','MH12AA1011'),
(12,'Honda Amaze','MH12AA1012'),
(13,'Tata Tiago','MH12AA1013'),
(14,'Hyundai Verna','MH12AA1014'),
(15,'Maruti Swift','MH12AA1015'),
(16,'Kia Sonet','MH12AA1016'),
(17,'Toyota Fortuner','MH12AA1017'),
(18,'Honda WRV','MH12AA1018'),
(19,'Tata Punch','MH12AA1019'),
(20,'Hyundai Santro','MH12AA1020'),
(21,'Maruti Ertiga','MH12AA1021'),
(22,'Kia Carnival','MH12AA1022');
select * from Vehicles;
----- insert into Riders table ----
INSERT INTO Riders (name, phone, email)
VALUES 
('Rahul Mehta', '9123456780', 'rahul@gmail.com'),
('Sneha Patil', '9988776655', 'sneha@gmail.com'),
('Sneha Patil','9123400002','sneha2@gmail.com'),
('Anita Sharma','9123400003','anita3@gmail.com'),
('Karan Verma','9123400004','karan4@gmail.com'),
('Priya Reddy','9123400005','priya5@gmail.com'),
('Amit Kumar','9123400006','amit6@gmail.com'),
('Ritika Joshi','9123400007','ritika7@gmail.com'),
('Vikram Singh','9123400008','vikram8@gmail.com'),
('Neha Mehta','9123400009','neha9@gmail.com'),
('Siddharth Sharma','9123400010','siddharth10@gmail.com'),
('Tina Kapoor','9123400011','tina11@gmail.com'),
('Manish Patil','9123400012','manish12@gmail.com'),
('Divya Reddy','9123400013','divya13@gmail.com'),
('Vishal Kumar','9123400014','vishal14@gmail.com'),
('Pooja Sharma','9123400015','pooja15@gmail.com'),
('Rashmi Singh','9123400016','rashmi16@gmail.com'),
('Aditya Mehta','9123400017','aditya17@gmail.com'),
('Neelam Joshi','9123400018','neelam18@gmail.com'),
('Ravi Verma','9123400019','ravi19@gmail.com'),
('Sanya Kapoor','9123400020','sanya20@gmail.com'),
('John Abraham','9123400021','john21@gmail.com'),
('Alice Joseph','9123400022','alice22@gmail.com');
select* from Riders;
-------- insert into payments -----
INSERT INTO Trips (driver_id, rider_id, vehicle_id, start_location, end_location, trip_date, fare, status)
VALUES
(1, 1, 1, 'Pune', 'Mumbai', '2025-10-14 10:00:00', 1200.00, 'Completed'),
(2, 2, 2, 'Delhi', 'Noida', '2025-10-14 11:30:00', 400.00, 'Completed'),
(1, 2, 1, 'Pune', 'Lonavala', '2025-10-13 09:45:00', 700.00, 'Completed'),
(3,3,3,'Bangalore','Mysore','2025-10-13 09:45:00',700.00,'Completed'),
(4,4,4,'Chennai','Coimbatore','2025-10-12 14:00:00',900.00,'Completed'),
(5,5,5,'Kolkata','Durgapur','2025-10-11 16:00:00',650.00,'Completed'),
(6,6,6,'Pune','Nashik','2025-10-10 12:30:00',500.00,'Completed'),
(7,7,7,'Delhi','Gurgaon','2025-10-09 18:00:00',450.00,'Completed'),
(8,8,8,'Mumbai','Pune','2025-10-08 09:00:00',1150.00,'Completed'),
(9,9,9,'Bangalore','Hosur','2025-10-07 10:15:00',750.00,'Completed'),
(10,10,10,'Chennai','Madurai','2025-10-06 14:45:00',1200.00,'Completed'),
(11,11,11,'Pune','Lonavala','2025-10-05 16:00:00',700.00,'Completed'),
(12,12,12,'Delhi','Noida','2025-10-04 11:30:00',400.00,'Completed'),
(13,13,13,'Bangalore','Mysore','2025-10-03 09:45:00',800.00,'Completed'),
(14,14,14,'Chennai','Coimbatore','2025-10-02 14:00:00',950.00,'Completed'),
(15,15,15,'Kolkata','Durgapur','2025-10-01 16:00:00',680.00,'Completed'),
(16,16,16,'Pune','Nashik','2025-09-30 12:30:00',550.00,'Completed'),
(17,17,17,'Delhi','Gurgaon','2025-09-29 18:00:00',470.00,'Completed'),
(18,18,18,'Mumbai','Pune','2025-09-28 09:00:00',1200.00,'Completed'),
(19,19,19,'Bangalore','Hosur','2025-09-27 10:15:00',770.00,'Completed'),
(20,20,20,'Chennai','Madurai','2025-09-26 14:45:00',1250.00,'Completed'),
(21,21,21,'Pune','Lonavala','2025-09-25 16:00:00',720.00,'Completed'),
(22,22,22,'Delhi','Noida','2025-09-24 11:30:00',420.00,'Completed');
----------- insert into trips tables -------
INSERT INTO Payments (trip_id, amount, method, payment_date)
VALUES
(1,1200.00,'UPI','2025-10-14 10:20:00'),
(2,400.00,'Cash','2025-10-14 11:45:00'),
(3,700.00,'Card','2025-10-13 10:00:00'),
(4,900.00,'UPI','2025-10-12 14:15:00'),
(5,650.00,'Cash','2025-10-11 16:20:00'),
(6,500.00,'Card','2025-10-10 12:45:00'),
(7,450.00,'UPI','2025-10-09 18:15:00'),
(8,1150.00,'Cash','2025-10-08 09:20:00'),
(9,750.00,'Card','2025-10-07 10:30:00'),
(10,1200.00,'UPI','2025-10-06 15:00:00'),
(11,700.00,'Cash','2025-10-05 16:15:00'),
(12,400.00,'Card','2025-10-04 11:45:00'),
(13,800.00,'UPI','2025-10-03 10:00:00'),
(14,950.00,'Cash','2025-10-02 14:30:00'),
(15,680.00,'Card','2025-10-01 16:10:00'),
(16,550.00,'UPI','2025-09-30 12:50:00'),
(17,470.00,'Cash','2025-09-29 18:20:00'),
(18,1200.00,'Card','2025-09-28 09:10:00'),
(19,770.00,'UPI','2025-09-27 10:20:00'),
(20,1250.00,'Cash','2025-09-26 14:50:00'),
(21,720.00,'Card','2025-09-25 16:15:00'),
(22,420.00,'UPI','2025-09-24 11:40:00');
select * from Payments;
/* still not executed ----
---------- views ------
------ trip details ----
CREATE VIEW View_TripDetails AS
SELECT 
    t.trip_id,
    d.name AS driver_name,
    r.name AS rider_name,
    v.model AS vehicle_model,
    v.plate_number,
    t.start_location,
    t.end_location,
    t.trip_date,
    t.fare,
    t.status
FROM Trips t
JOIN Drivers d ON t.driver_id = d.driver_id
JOIN Riders r ON t.rider_id = r.rider_id
JOIN Vehicles v ON t.vehicle_id = v.vehicle_id;
----- paymentsummary -----
CREATE VIEW View_PaymentSummary AS
SELECT 
    d.driver_id,
    d.name AS driver_name,
    COUNT(p.payment_id) AS total_trips,
    SUM(p.amount) AS total_earnings,
    ROUND(AVG(p.amount), 2) AS avg_fare
FROM Payments p
JOIN Trips t ON p.trip_id = t.trip_id
JOIN Drivers d ON t.driver_id = d.driver_id
GROUP BY d.driver_id, d.name
ORDER BY total_earnings DESC;
-------- 
CREATE VIEW View_RiderPaymentHistory AS
SELECT 
    r.rider_id,
    r.name AS rider_name,
    COUNT(p.payment_id) AS total_trips,
    SUM(p.amount) AS total_spent,
    ROUND(AVG(p.amount), 2) AS avg_fare
FROM Payments p
JOIN Trips t ON p.trip_id = t.trip_id
JOIN Riders r ON t.rider_id = r.rider_id
GROUP BY r.rider_id, r.name
ORDER BY total_spent DESC;
------ */


