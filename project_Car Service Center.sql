
CREATE TABLE Customer (
    Customer_ID INT PRIMARY KEY,
    first_name NVARCHAR(10) NOT NULL,
    last_name NVARCHAR(50) NOT NULL,
    Email NVARCHAR(20) UNIQUE,
);

INSERT INTO Customer (Customer_ID, first_name, last_name, Email) VALUES
(1,  'Ahmed','Hassan','ahmed@mail.com'),
(2,  'Mohamed','Ali','moh@mail.com'),
(3,  'Sara','Ibrahim','sara@mail.com'),
(4,  'Nour','Mahmoud','nour@mail.com'),
(5,  'Omar','Khalil','omar@mail.com'),
(6,  'Layla','Youssef','layla@mail.com'),
(7,  'Khaled','Farouk','khaled@mail.com'),
(8,  'Rana','Saleh','rana@mail.com'),
(9,  'Tarek','Gamal','tarek@mail.com'),
(10, 'Dina','Adel','dina@mail.com'),
(11, 'Hossam','Nasser','hossam@mail.com'),
(12, 'Mona','Kamel','mona@mail.com'),
(13, 'Yasser','Saad','yasser@mail.com'),
(14, 'Hana','Ramzy','hana@mail.com'),
(15, 'Wael','Fathy','wael@mail.com');


update Customer set first_name = 'Ahmed' where Customer_ID = 2;


CREATE TABLE Customer_Address (
    Address NVARCHAR(50) NOT NULL,
    Customer_ID  INT NOT NULL,
    PRIMARY KEY (Address, Customer_ID),
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);

INSERT INTO Customer_Address (Address, Customer_ID) VALUES
('12 Nile St, Cairo',1),
('45 Tahrir Sq, Giza',2),
('7 Ramses Ave, Cairo',3),
('33 October City',4),
('21 Maadi, Cairo',5),
('9 Mohandessin, Giza',6),
('55 Heliopolis, Cairo',7),
('14 Zamalek, Cairo',8),
('88 Nasr City, Cairo',9),
('3 Dokki, Giza',10),
('67 Obour City',11),
('29 New Cairo',12),
('11 Shubra, Cairo',13),
('40 Alexandria',14),
('5 Ismailia',15);

CREATE TABLE Customer_Phone (
    Customer_ID  INT NOT NULL,
    Phone NVARCHAR(11)NOT NULL,
    PRIMARY KEY (Customer_ID, Phone),
    CONSTRAINT CHK_Phone_Length CHECK (LEN(Phone) BETWEEN 10 AND 11),
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);

INSERT INTO Customer_Phone (Customer_ID, Phone) VALUES
(1,  '01150145448'),
(2,  '01008405563'),
(3,  '01223456789'),
(4,  '01534567890'),
(5,  '01045678901'),
(6,  '01156789012'),
(7,  '01267890123'),
(8,  '01578901234'),
(9,  '01089012345'),
(10, '01190123456'),
(11, '01201234567'),
(12, '01512345678'),
(13, '01023456789'),
(14, '01134567890'),
(15, '01245678901');

CREATE TABLE Car (
    Car_ID INT PRIMARY KEY,
    Plate_Number NVARCHAR(15) NOT NULL UNIQUE,
    Brand NVARCHAR(10) NOT NULL,
    Model NVARCHAR(10)   NOT NULL,
    Year INT NOT NULL
    CONSTRAINT CHK_Car_Year
    CHECK (Year BETWEEN 1900 AND 2100),
    Customer_ID INT NOT NULL,
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);

INSERT INTO Car (Car_ID, Plate_Number, Brand, Model, Year, Customer_ID) VALUES
(1,'ABC-1234', 'Toyota', 'Corolla', 2018, 1),
(2,'DEF-5678', 'Hyundai','Elantra', 2020, 2),
(3,'GHI-9012', 'Kia','Sportage', 2019, 3),
(4,'JKL-3456', 'BMW','X5', 2021, 4),
(5,'MNO-7890', 'Toyota','Camry', 2017, 5),
(6,'PQR-1234', 'Honda','Civic', 2022, 6),
(7,'STU-5678', 'Mazda','CX5', 2016, 7),
(8,'VWX-9012', 'Nissan','Sunny',2015, 8),
(9,'YZA-3456', 'Ford','Focus',2020, 9),
(10,'BCD-7890', 'Chevrol','Cruze', 2018, 10),
(11,'EFG-1234', 'Toyota','Yaris', 2021, 11),
(12,'HIJ-5678', 'Hyundai','Tucson',2019, 12),
(13,'KLM-9012', 'Kia', 'Cerato',2022, 13),
(14,'NOP-3456', 'BMW','320i', 2020, 14),
(15,'QRS-7890', 'Honda','Accord',2023, 15);



CREATE TABLE Service_Order (
    Order_ID INT PRIMARY KEY,
    day INT NOT NULL
    CONSTRAINT CHK_Order_Day CHECK (day BETWEEN 1 AND 31),
    month INT NOT NULL
    CONSTRAINT CHK_Order_Month CHECK (month BETWEEN 1 AND 12),
    year INT NOT NULL
    CONSTRAINT CHK_Order_Year  CHECK (year  BETWEEN 2000 AND 2100),
    Problem_Description NVARCHAR(500) NOT NULL,
    Status NVARCHAR(10) NOT NULL
    CONSTRAINT CHK_Order_Status
    CHECK (Status IN ('Pending','InProgress','Done','Cancelled'))
);

INSERT INTO Service_Order (Order_ID, day, month, year, Problem_Description, Status) VALUES
(1, 5,1, 2024,'Engine making noise, oil needs change','Done'),
(2, 10,1, 2024,'Brakes squeaking when stopping','Done'),
(3, 15,2, 2024,'Tires worn unevenly, needs rotation','Done'),
(4, 20,2, 2024,'Engine misfiring and poor fuel economy','InProgress'),
(5, 3,3, 2024,'AC not cooling properly','Done'),
(6, 8,3, 2024,'Transmission slipping between gears','InProgress'),
(7, 12,4, 2024,'Battery draining overnight','Pending'),
(8, 17,4, 2024,'Car bouncing excessively on bumps','Done'),
(9, 22,5, 2024,'Exhaust very loud and smoky','Done'),
(10,27,5, 2024,'Steering pulling to the right','InProgress'),
(11 ,2, 6, 2024,'Air filter clogged, poor acceleration','Done'),
(12,7, 6, 2024,'Engine overheating, coolant leak','Done'),
(13,11,7, 2024,'Complete engine failure, needs overhaul','InProgress'),
(14,16,7, 2024,'Gearbox grinding on gear change','Pending'),
(15,21,8, 2024,'Rough idle and engine hesitation at startup','Done');


CREATE TABLE Customer_Order_Service_Order (
    Customer_ID INT  NOT NULL,
    Order_ID INT NOT NULL,
    PRIMARY KEY (Customer_ID,Order_ID),
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID),
    FOREIGN KEY (Order_ID) REFERENCES Service_Order(Order_ID)
);
INSERT INTO Customer_Order_Service_Order (Customer_ID, Order_ID) VALUES
(1,  1),
(2,  2),
(3,  3),
(4,  4),
(5,  5),
(6,  6),
(7,  7),
(8,  8),
(9,  9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15);


CREATE TABLE it_has (
    Car_ID INT  NOT NULL,
    Order_ID INT NOT NULL,
    PRIMARY KEY (Car_ID,Order_ID),
    FOREIGN KEY (Car_ID)REFERENCES Car(Car_ID),
    FOREIGN KEY (Order_ID) REFERENCES Service_Order(Order_ID)
);
INSERT INTO it_has (Car_ID, Order_ID) VALUES
(1,  1),
(2,  2),
(3,  3),
(4,  4),
(5,  5),
(6,  6),
(7,  7),
(8,  8),
(9,  9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15);


CREATE TABLE Service (
    Service_ID INT PRIMARY KEY,
    Cost INT NOT NULL
    CONSTRAINT CHK_Service_Cost CHECK (Cost >= 0),
    name NVARCHAR(50)   NOT NULL  UNIQUE
);

INSERT INTO Service (Service_ID, Cost, name) VALUES
(1,  500,  'Oil Change'),
(2,  1200, 'Brake Service'),
(3,  800,  'Tire Rotation'),
(4,  3000, 'Engine Tune-Up'),
(5,  600,  'AC Service'),
(6,  2500, 'Transmission'),
(7,  400,  'Battery Check'),
(8,  1500, 'Suspension'),
(9,  700,  'Exhaust Repair'),
(10, 900,  'Wheel Align'),
(11, 350,  'Filter Change'),
(12, 1100, 'Coolant Flush'),
(13, 4500, 'Engine Overhaul'),
(14, 2200, 'Gearbox Service'),
(15, 650,  'Spark Plugs');






CREATE TABLE Service_Details (
    Service_Details_ID  INT PRIMARY KEY,
    Notes NVARCHAR(500),
    Order_ID INT NOT NULL,
    Service_ID INT NOT NULL,
    FOREIGN KEY(Order_ID)REFERENCES Service_Order(Order_ID),
    FOREIGN KEY(Service_ID)REFERENCES Service(Service_ID)
);
INSERT INTO Service_Details (Service_Details_ID, Notes, Order_ID, Service_ID) VALUES
(1,  'Used synthetic 5W-30 oil, replaced filter', 1,  1),
(2,  'Replaced front brake pads and resurfaced rotors', 2,  2),
(3,  'Rotated all 4 tires, checked pressure',3,  3),
(4,  'Replaced spark plugs and fuel injectors cleaned', 4,  4),
(5,  'Recharged refrigerant, cleaned condenser',  5,  5),
(6,  'Replaced transmission fluid and filter',  6,  6),
(7,  'Tested battery load, replaced with new 70Ah',  7,  7),
(8,  'Replaced front struts and rear shock absorbers',8,  8),
(9,  'Welded exhaust pipe, replaced muffler', 9,  9),
(10, 'Adjusted camber and toe on all wheels', 10, 10),
(11, 'Replaced air and cabin filters', 11, 11),
(12, 'Flushed coolant system, fixed radiator hose leak',  12, 12),
(13, 'Complete engine strip-down and rebuild in progress', 13, 13),
(14, 'Removed gearbox for full inspection and repair', 14, 14),
(15, 'Replaced all 4 spark plugs, reset ECU',15, 15);





CREATE TABLE technical (
    Tech_ID INT PRIMARY KEY,
    first_name NVARCHAR(30) NOT NULL,
    last_name NVARCHAR(50) NOT NULL,
    Specialty NVARCHAR(30) NOT NULL,
    Salary INT NOT NULL
    CONSTRAINT CHK_Tech_Salary CHECK (Salary > 0),
    age INT NOT NULL
    CONSTRAINT CHK_Tech_Age    CHECK (age BETWEEN 18 AND 65),
    Super_tech INT, 
    Service_Details_ID INT,
    FOREIGN KEY (Super_tech) REFERENCES technical(Tech_ID),
    FOREIGN KEY (Service_Details_ID) REFERENCES Service_Details(Service_Details_ID)
);


INSERT INTO technical (Tech_ID, first_name, last_name, Specialty, Salary, age, Super_tech, Service_Details_ID) VALUES
(1,  'Karim','Mansour','Engine',8000, 40, NULL, 1),
(2,  'Samir','Lotfy', 'Brakes',6500, 35, 1, 2),
(3,  'Ashraf','Barakat','Tires',5500, 30, 1,  3),
(4,  'Fathy','Gouda', 'Engine',7000, 38, 1, 4),
(5,  'Magdy','Zaki', 'AC',6000, 33, 1,5),
(6,  'Walid','Sherif', 'Transmission', 7500, 42, 1,6),
(7,  'Hesham', 'Naguib', 'Electrical', 5800, 29, 1,7),
(8,  'Ramy','Aziz',  'Suspension', 6200, 36, 1, 8),
(9,  'Ayman','Helal', 'Exhaust', 5500, 31, 1,  9),
(10, 'Bassem','Ragab', 'Wheel Align',6000, 34, 1,10),
(11, 'Samer', 'Adly', 'Filters',5200, 27, 1, 11),
(12, 'Mustafa','Wahby',   'Cooling',6500, 39, 1,12),
(13, 'Nader', 'Tawfik', 'Engine',7800, 45, 1, 13),
(14, 'Ehab', 'Samir', 'Transmission',  7000, 37, 1,14),
(15, 'Taamer', 'Morsy', 'Engine',  6800, 41, 1,15);
update technical set first_name='abdo' where Tech_ID=5
select * from technical


SELECT * FROM technical where first_name like '%s%'
select * from technical  where age>=25 and Salary>=8000
SELECT * FROM technical where not first_name ='Taamer'
SELECT * FROM technical where not first_name in ('Taamer','Samer') 
select top 5 * from technical

SELECT * FROM technical where age between 30 and 40
select * from technical where Super_tech is NULL
select Tech_ID as technical_ID from technical 



CREATE TABLE Invoice (
    Invoice_ID INT PRIMARY KEY,
    Total INT  NOT NULL
    CONSTRAINT CHK_Invoice_Total CHECK (Total >= 0),
    Date INT  NOT NULL,
    Order_ID INT  NOT NULL  UNIQUE,
    FOREIGN KEY (Order_ID) REFERENCES Service_Order(Order_ID)
);

INSERT INTO Invoice (Invoice_ID, Total, Date, Order_ID) VALUES
(1,500, 20240110, 1),
(2, 1200, 20240115, 2),
(3, 800,20240220, 3),
(4, 3000, 20240225, 4),
(5, 600, 20240308, 5),
(6, 2500,20240313, 6),
(7, 400, 20240417, 7),
(8, 1500 ,20240422, 8),
(9, 700,20240527, 9),
(10,900,20240601, 10),
(11,350,20240707, 11),
(12,1100,20240712, 12),
(13,4500,20240816, 13),
(14,2200,20240821, 14),
(15,650, 20240926, 15);
select Order_ID from Invoice where Invoice_ID=7


CREATE TABLE Payment (
    Payment_ID  INT PRIMARY KEY,
    Method NVARCHAR(50)   NOT NULL
    CONSTRAINT CHK_Payment_Method
    CHECK (Method IN ('Cash','Card','BankTransfer','Online')),
    day INT NOT NULL CONSTRAINT CHK_Pay_Day CHECK (day BETWEEN 1 AND 31),
    month INT NOT NULL CONSTRAINT CHK_Pay_Month CHECK (month BETWEEN 1 AND 12),
    year INT NOT NULL CONSTRAINT CHK_Pay_Year CHECK (year BETWEEN 2000 AND 2100),
    Invoice_ID INT NOT NULL,
    FOREIGN KEY (Invoice_ID) REFERENCES Invoice(Invoice_ID)
);

INSERT INTO Payment (Payment_ID, Method, day, month, year, Invoice_ID) VALUES
(1,'Cash', 10, 1, 2024, 1),
(2,'Card', 15, 1, 2024, 2),
(3,'BankTransfer', 20, 2, 2024, 3),
(4, 'Online', 25, 2, 2024, 4),
(5, 'Cash', 8, 3, 2024, 5),
(6, 'Card',  13, 3, 2024, 6),
(7, 'Cash',17, 4, 2024, 7),
(8, 'BankTransfer', 22, 4, 2024, 8),
(9, 'Online',27, 5, 2024, 9),
(10,'Cash', 1, 6, 2024, 10),
(11,'Card', 7, 6, 2024, 11),
(12,'Cash', 12, 7, 2024, 12),
(13,'BankTransfer', 16, 7, 2024, 13),
(14,'Online',  21, 8, 2024, 14),
(15,'Card',  26, 8, 2024, 15);


CREATE TABLE Store (
    Spare_part_name NVARCHAR(15) PRIMARY KEY,
    Store_ID INT NOT NULL,
    Made_in NVARCHAR(50) NOT NULL,
    Num_of_Spare_part INT NOT NULL
    CONSTRAINT CHK_Store_Qty   CHECK (Num_of_Spare_part >= 0),
    Price INT NOT NULL
    CONSTRAINT CHK_Store_Price CHECK (Price > 0),
    Tech_ID INT,
    Start_Date INT,
    FOREIGN KEY(Tech_ID) REFERENCES technical(Tech_ID)
);


alter table Store add the_date varchar(11);
alter table Store drop column Start_Date
select * from Store

UPDATE Store SET the_date = '2026-07-05' WHERE Store_ID = 1
UPDATE Store SET the_date = '2026-01-08' WHERE Store_ID = 2
UPDATE Store SET the_date = '2026-12-09' WHERE Store_ID = 3
UPDATE Store SET the_date = '2026-07-05' WHERE Store_ID = 4
UPDATE Store SET the_date = '2026-01-08' WHERE Store_ID = 5
UPDATE Store SET the_date = '2026-12-09' WHERE Store_ID = 6
UPDATE Store SET the_date = '2026-07-05' WHERE Store_ID = 7
UPDATE Store SET the_date = '2026-01-08' WHERE Store_ID = 8
UPDATE Store SET the_date = '2026-12-09' WHERE Store_ID = 9
UPDATE Store SET the_date = '2026-07-05' WHERE Store_ID = 10
UPDATE Store SET the_date = '2026-01-08' WHERE Store_ID =11
UPDATE Store SET the_date = '2026-12-09' WHERE Store_ID = 12
UPDATE Store SET the_date = '2026-07-05' WHERE Store_ID = 13
UPDATE Store SET the_date = '2026-01-08' WHERE Store_ID = 14
UPDATE Store SET the_date = '2026-12-09' WHERE Store_ID = 15


INSERT INTO Store (Spare_part_name, Store_ID, Made_in, Num_of_Spare_part, Price, Tech_ID) VALUES
('Oil Filter', 1, 'Japan', 50,  120, 1),
('Brake Pad', 1, 'Germany', 30,  350, 2 ),
('Air Filter', 2, 'China', 40,  100, 3),
('Spark Plug', 2, 'Japan', 100, 80, 4 ),
('AC Refrigerant', 3, 'USA', 20, 450, 5 ),
('Trans Filter', 3, 'Germany',15, 600, 6 ),
('Car Battery',1, 'Egypt',  25, 900, 7 ),
('Strut Mount',  2, 'Japan',10, 750, 8 ),
('Muffler',  3, 'China', 12, 550, 9 ),
('Wheel Bearing', 1, 'Germany', 20, 400, 10),
('Cabin Filter', 2, 'China',60, 90,  11),
('Radiator Hose', 3, 'Japan', 35, 200, 12),
('Piston Ring', 1, 'Germany', 8,  1200,13),
('Gearbox Seal', 2, 'Japan', 10, 500, 14),
('Ignition Coil', 3, 'USA', 22, 650, 15);






CREATE TABLE Service_Parts (
    Service_ID INT PRIMARY KEY,
    Quantity INT NOT NULL
    CONSTRAINT CHK_SP_Qty CHECK (Quantity > 0),
    Service_Details_ID INT NOT NULL,
    Spare_part_name NVARCHAR(15) NOT NULL,
    FOREIGN KEY (Service_Details_ID)REFERENCES Service_Details(Service_Details_ID),
    FOREIGN KEY (Spare_part_name)REFERENCES Store(Spare_part_name)
);




INSERT INTO Service_Parts (Service_ID, Quantity, Service_Details_ID, Spare_part_name) VALUES
(1, 2, 1,'Oil Filter'),
(2, 4,  2,'Brake Pad'),
(3, 1, 3,'Air Filter'),
(4, 4, 4,'Spark Plug'),
(5, 1, 5,'AC Refrigerant'),
(6, 1, 6,'Trans Filter'),
(7, 1, 7, 'Car Battery'),
(8, 2, 8, 'Strut Mount'),
(9, 1, 9, 'Muffler'),
(10,2, 10,'Wheel Bearing'),
(11, 2, 11,'Cabin Filter'),
(12, 1, 12,'Radiator Hose'),
(13, 4, 13,'Piston Ring'),
(14, 2, 14,'Gearbox Seal'),
(15, 4, 15,'Ignition Coil');



CREATE TABLE technical_Used_Service_Parts (
    Tech_ID INT NOT NULL,
    Service_ID  INT NOT NULL,
    PRIMARY KEY (Tech_ID, Service_ID),
    FOREIGN KEY (Tech_ID)REFERENCES technical(Tech_ID),
    FOREIGN KEY (Service_ID)REFERENCES Service_Parts(Service_ID)
);


INSERT INTO technical_Used_Service_Parts (Tech_ID, Service_ID) VALUES
(1, 1),
(2,2),
(3, 3),
(4,4),
(5,5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10,10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15);



CREATE TABLE Order_buying_Store (
    Order_ID INT NOT NULL,
    Spare_part_name NVARCHAR(15) NOT NULL,
    PRIMARY KEY (Order_ID, Spare_part_name),
    FOREIGN KEY (Order_ID) REFERENCES Service_Order(Order_ID),
    FOREIGN KEY (Spare_part_name) REFERENCES Store(Spare_part_name)
);

INSERT INTO Order_buying_Store (Order_ID, Spare_part_name) VALUES
(1,'Oil Filter'),
(2,'Brake Pad'),
(3,'Air Filter'),
(4,'Spark Plug'),
(5,'AC Refrigerant'),
(6,'Trans Filter'),
(7,'Car Battery'),
(8, 'Strut Mount'),
(9, 'Muffler'),
(10,'Wheel Bearing'),
(11,'Cabin Filter'),
(12,'Radiator Hose'),
(13,'Piston Ring'),
(14,'Gearbox Seal'),
(15,'Ignition Coil');


select * from technical 










select * from Order_buying_Store;
select Spare_part_name from Order_buying_Store
SELECT * FROM technical WHERE age > 30 and Salary > 5000




select * from Service_Order
select * from Payment


select * from Store










update Customer set first_name='Elsawy'  where customer_id=2

select *from customer;

delete from Customer where Customer_ID=16



insert into Customer ( Customer_ID, first_name,last_name,Address, Email )values
 (16, 'refat','ahmed','f;kfs;ljv','abdo@ld')

 delete from Customer where Customer_ID=16;
 
 alter table Customer

 drop   column  Customer_ID,first_name

 select top 2 * from Customer
