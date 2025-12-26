/*Daniel Perez Baez*//*ID:23961691*//*CSCI Database and Mining*/
/*"This is the Miltons Hotel that I developed from scratch!""*/

DROP DATABASE IF EXISTS Hotel_M;
CREATE DATABASE IF NOT EXISTS Hotel_M;
USE Hotel_M;

/*Define customer, naming it CustomerID to represent it as an identifier*/
CREATE TABLE Customer(
    CustomerID INT PRIMARY KEY, 
    firstname VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    PhoneNumber VARCHAR(14),
    Email VARCHAR(50)
    );
    
/*Each rooms would have a room number, room type, and the amount of people that can be in the room.*/
CREATE TABLE Room(
    RoomNumber INT PRIMARY KEY, 
    RoomType VARCHAR(10), 
    LimitCompacity Int
    );
    
/*This would track the log of people booking a room*/
/*The forgein key are connected to the customers and the rooms.*/
CREATE TABLE Reservation(
    ReservationID INT PRIMARY KEY, 
    CustomerID INT, 
    RoomNumber INT, 
    CheckIn DATE, 
    Checkout DATE, 
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID), 
    FOREIGN KEY (RoomNumber) REFERENCES Room(RoomNumber)
    );
    
/*These are all data based on guests, rooms, and reservations*/
INSERT INTO Customer(CustomerID, firstname, LastName, PhoneNumber, Email)
VALUES
(1, 'Daniel', 'Perez Baez', '1-347-977-2706', 'daniel.perezbaez@jjay.cuny.edu'),/*Daniel*/
(2, 'Tiana', 'Delgado', '1-347-269-3175', 'tiana.delgado@jjay.cuny.edu'),/*Tiana*/
(3, 'Shaylee', 'Delgado', '1-247-977-6178', 'shaylee.delgado@landmark.hs.org'),/*Shaylee*/
(4, 'Barbra', 'Gomez', '1-347-998-5716', 'barkleyson@gmail.com');/*Barbra*/
INSERT INTO Room(RoomNumber, RoomType, LimitCompacity)
VALUES
(85, 'Deluxe Suite', 4),/*Daniel*/
(104, 'Twins Deluxe', 2),/*Tiana*/
(105, 'Standard Room', 1),/*Shaylee*/ 
(23, 'Deluxe Suite', 4);/*Barbra*/
INSERT INTO Reservation(ReservationID, CustomerID, RoomNumber, CheckIn, CheckOut)
VALUES
(1001, 1, 85, '2025-04-18', '2025-04-24'),/*Daniel*/ 
(1002, 2, 104, '2025-04-18', '2025-04-24'),/*Tiana*/
(1003, 3, 105, '2025-04-18', '2025-04-24'),/*Shaylee*/
(1004, 4, 23, '2025-04-18', '2025-04-24');/*Barbra*/

/*This is to update Daniel's phone number*/
UPDATE Customer
SET PhoneNumber = '1-347-962-3761'/*Updating my Phone number*/
WHERE CustomerID = 1;/*Referncing my Customer ID*/ 
SELECT * FROM Customer;

/*This is to update Daniel's Room type*/
UPDATE Room
SET RoomType = 'King Suite'/*Updating Room type preferance*/
WHERE RoomNumber = 85;/*Refferencing my Customer ID*/
SELECT * FROM Room;

/*This is to update Daniel's reservation checkout date*/
UPDATE Reservation
SET CheckIN = '2025-04-18', Checkout = '2025-04-28'/*Updating/increasing date*/
WHERE ReservationID = 1001;/*Referencing my Reservation ID*/
SELECT * FROM Reservation;

/*This is to delete the entire records from Guest 4, Barbra*/
/*When viewing data, its to grab all records in the table*/
DELETE FROM Reservation WHERE CustomerID = 4; /*Deleting Barbra's data(Reservation)*/
DELETE FROM Customer WHERE CustomerID = 4; /*Deleting Barbra's data(Customer)*/
SELECT * FROM Customer;
SELECT * FROM Reservation;