CREATE TABLE Restaurant (
  RestaurantID INT PRIMARY KEY,
  Name VARCHAR(100),
  Phone VARCHAR(20),
  Email VARCHAR(100),
  Address VARCHAR(255),
  CuisineType VARCHAR(50)
);

CREATE TABLE MenuItem (
  MenuItemID INT PRIMARY KEY,
  RestaurantID INT FOREIGN KEY,
  MenuName VARCHAR(100),
  Price DECIMAL(6,2),
  TotalPrice DECIMAL (6,2)
);

CREATE TABLE Customer (
  CustomerID INT PRIMARY KEY,
  CustomerName VARCHAR (50),
  CustomerEmail VARCHAR (60),
  CustomerPhone VARCHAR (15),
  customerAdress VARCHAR (200),
);

CREATE TABLE Orders  (
    OrderID INT PRIMARY KEY,
    CustomerID INT FOREIGN KEY,
    RestaurantID INT FOREIGN KEY,
    OrderDate DATETIME,
    TotalAmount DECIMAL(8,2
);

CREATE TABLE Driver  (
    DriverID INT PRIMARY KEY,
    DriverName VARCHAR(50),
    DriverPhone VARCHAR(15),
    VehicleDetails VARCHAR(100
);

CREATE TABLE Payment  (
    PaymentID INT PRIMARY KEY,
    OrderID INT FOREIGN KEY,
    PaymentMethod VARCHAR(50),
    PaymentDate DATETIME,
    Amount DECIMAL(8,2
);