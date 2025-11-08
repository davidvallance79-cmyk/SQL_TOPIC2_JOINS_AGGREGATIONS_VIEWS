#Team Lab Work

#Task: In teams, design and create the DDL for a simple student information system.
#Requirements:
#Create three tables: Students, Courses, and Enrollments.
#Students table: StudentID (Primary Key), FirstName, LastName, Email.
#Courses table: CourseID (Primary Key), CourseName, Credits.
#Enrollments table: EnrollmentID (Primary Key), StudentID (Foreign Key), CourseID (Foreign Key), Grade.
#Write a single .sql script in a VS Code project that creates all three tables with the correct primary and foreign key constraints.
#Add comments to your SQL script explaining the purpose of each table.
#Deliverable: A GitHub repository containing the .sql

CREATE TABLE Students   (
    StudentID INT PRIMARY KEY AUTO INCREMENT,
    FirstName VARCHAR (30),
    Lastame VARCHAR (30),
    Email VHAR CHAR (150),
);
#This table stotres information about students including thier uniquieID (PK), first name, last name, and email address.
Create Table Coures  (
    CourseID INT PRIMARY KEY AUTO INCREMENT,
    CourseName VARCHAR (100),
    Credits INT,
);
#This table stores information about courses including their unique ID (PK), course name, and number of credits.
CREATE TABLE Enrollments    (
    EnrollmentID INT PRIMARY KEY AUTO INCREMENT,
    StudentID INT FOREIGN KEY,
    CourseID INT FOREIGN KEY,
    Grade VARCHAR (2),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID   
);
#This table records the enrollment of students in courses, linking StudentID and CourseID as foreign keys, along with the grade received.
)

#Assignment

#Create the DDL for a database to track Customers, Products, and Purchases for a retail store.

#Write the CREATE TABLE statements for all three tables.
#Ensure you define primary keys for each table and foreign keys to link them appropriately.
#After creating the tables, write ALTER TABLE statements to add a PhoneNumber column to the Customers table and a Description column to the Products
#Include comments in your script.
 
CREATE TABLE Customers  (
    CustomerID INT PRIMARY KEY AUTO INCREMRNT,
    CustomerFirstName) VARCHAR (30),
    CustomerLastName VARCHAR (30),
    CustomerEmail VARCHAR (100),
    );
#This table stores information about customers including their unique ID (PK), first name, last name, and email address.

CREATE TABLE Products  (
    ProductID VARCHAR (50) PRIMARY KEY,
    ProductName VARCHAR (100),
    Price DECIMAL (10, 2),
);
#This table stores information about products including their unique ID (PK), product name, and price.

CREATE TABLE Purchases  (
    PurchaseID INT PRIMARY KEY AUTO INCREMENT,
    CustomerID INT FOREIGN KEY,
    ProductID VARCHAR (50) FOREIGN KEY,
    PurchaseDate DATE,  
    Quantity INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
  );

ALTER TABLE Customers  (
    ADD PhoneNumber VARCHAR (15);
  );
#This statement adds a PhoneNumber column to the Customers table to store customer phone numbers.

ALTER TABLE Products  (
    ADD Description VARCHAR (255),
);
#This statement adds a Description column to the Products table to store product descriptions.

    
    Short Answers Test

#Explain the difference between a primary key and a unique key.
#A primary key is a column or a set of columns that uniquely identifies each row in a table and cannot contain NULL values. A unique key also ensures that all values in a column or a set of columns are unique, but it can allow NULL values (unless specified otherwise). Each table can have only one primary key, while it can have multiple unique keys.

#Describe a situation where you would use ALTER TABLE. Provide a concrete example with before and after table structures.
#You would use ALTER TABLE when you need to modify the structure of an existing table, such as adding a new column, changing a column's data type, or dropping a column. For example, if you have a Customers table and you want to add a PhoneNumber column, you would use the following commands:

#Before:
#CREATE TABLE Customers (
#    CustomerID INT PRIMARY KEY,
#    CustomerFirstName VARCHAR(30),
#    CustomerLastName VARCHAR(30),
#    CustomerEmail VARCHAR(100)
#);
#After:
#ALTER TABLE Customers
#    ADD PhoneNumber VARCHAR(15);
);

#Why is it important to separate SQL into different sub-languages (DDL, DML, etc.)?
It is important to separate SQL into different sub-languages because each sub-language serves a specific purpose and helps organize SQL commands based on their functionality. DDL (Data Definition Language) is used for defining and managing database structures, such as creating or altering tables. DML (Data Manipulation Language) is used for manipulating data within those structures, such as inserting, updating, or deleting records. This separation enhances clarity, maintainability, and efficiency in database management and development.
